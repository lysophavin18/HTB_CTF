package main

import (
	"bytes"
	"context"
	"encoding/json"
	"io"
	"log"
	"net/http"
	"net/url"
	"os"
	"strings"
	"time"

	"github.com/chromedp/cdproto/fetch"
	"github.com/chromedp/cdproto/network"
	"github.com/chromedp/chromedp"
)

func env(key, def string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return def
}

func main() {
	base := strings.TrimRight(env("GATEWAY_INTERNAL", "http://127.0.0.1:8090"), "/")
	allowedOrigin, err := url.Parse(base)
	if err != nil || allowedOrigin.Scheme == "" || allowedOrigin.Host == "" {
		log.Fatalf("[warden] invalid GATEWAY_INTERNAL: %q", base)
	}
	login := env("WARDEN_LOGIN", "warden@htb.com")
	password := env("WARDEN_PASSWORD", "")
	queueToken := env("WARDEN_QUEUE_TOKEN", "")
	browser := env("BROWSER_BIN", "/usr/bin/chromium")
	dwell := 6 * time.Second

	log.Printf("[warden] base=%s login=%s", base, login)

	allocCtx, cancelAlloc := chromedp.NewExecAllocator(context.Background(),
		append(chromedp.DefaultExecAllocatorOptions[:],
			chromedp.ExecPath(browser),
			chromedp.NoSandbox,
			chromedp.Flag("headless", "new"),
			chromedp.Flag("disable-gpu", true),
			chromedp.Flag("disable-dev-shm-usage", true),
			chromedp.Flag("disable-background-networking", true),
			chromedp.Flag("safebrowsing-disable-auto-update", true),
			chromedp.Flag("disable-component-update", true),
			chromedp.Flag("disable-sync", true),
		)...)
	defer cancelAlloc()

	for {
		paths := fetchQueue(base, queueToken)
		for _, p := range paths {
			if !strings.HasPrefix(p, "/") {
				continue
			}
			sid := wardenSession(base, login, password)
			if sid == "" {
				log.Printf("[warden] login failed, skipping visit")
				continue
			}
			visit(allocCtx, base+p, allowedOrigin, sid, dwell)
		}
		time.Sleep(2 * time.Second)
	}
}

func wardenSession(base, login, password string) string {
	body, _ := json.Marshal(map[string]string{"login": login, "password": password})
	resp, err := http.Post(base+"/api/login", "application/json", bytes.NewReader(body))
	if err != nil {
		return ""
	}
	defer resp.Body.Close()
	_, _ = io.Copy(io.Discard, resp.Body)
	for _, c := range resp.Cookies() {
		if c.Name == "cs_session" {
			return c.Value
		}
	}
	return ""
}

func fetchQueue(base, token string) []string {
	req, err := http.NewRequest("GET", base+"/internal/queue", nil)
	if err != nil {
		return nil
	}
	if token != "" {
		req.Header.Set("X-Warden-Token", token)
	}
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		return nil
	}
	defer resp.Body.Close()
	var out struct {
		Paths []string `json:"paths"`
	}
	if json.NewDecoder(resp.Body).Decode(&out) != nil {
		return nil
	}
	return out.Paths
}

func visit(allocCtx context.Context, targetURL string, allowedOrigin *url.URL, sid string, dwell time.Duration) {
	ctx, cancel := chromedp.NewContext(allocCtx)
	defer cancel()
	ctx, cancelT := context.WithTimeout(ctx, dwell+20*time.Second)
	defer cancelT()

	chromedp.ListenTarget(ctx, func(event any) {
		paused, ok := event.(*fetch.EventRequestPaused)
		if !ok {
			return
		}
		go func() {
			if paused.Request == nil {
				_ = chromedp.Run(ctx, fetch.FailRequest(paused.RequestID, network.ErrorReasonBlockedByClient))
				return
			}
			requestURL, err := url.Parse(paused.Request.URL)
			if err == nil && sameOrigin(requestURL, allowedOrigin) {
				_ = chromedp.Run(ctx, fetch.ContinueRequest(paused.RequestID))
				return
			}
			_ = chromedp.Run(ctx, fetch.FailRequest(paused.RequestID, network.ErrorReasonBlockedByClient))
		}()
	})

	log.Printf("[warden] visiting %s", targetURL)
	err := chromedp.Run(ctx,
		network.Enable(),
		fetch.Enable(),
		network.SetCookie("cs_session", sid).
			WithDomain("127.0.0.1").WithPath("/").WithHTTPOnly(true),
		chromedp.Navigate(targetURL),
		chromedp.Sleep(dwell),
	)
	if err != nil {
		log.Printf("[warden] visit error: %v", err)
	}
}

func sameOrigin(requestURL, allowedOrigin *url.URL) bool {
	return strings.EqualFold(requestURL.Scheme, allowedOrigin.Scheme) &&
		strings.EqualFold(requestURL.Host, allowedOrigin.Host)
}
