package registry

import (
	"bytes"
	"io"
	"net/http"
)

type Client struct {
	base  string
	token string
}

func New(base, token string) *Client {
	return &Client{base: base, token: token}
}

func (c *Client) Certify(blob []byte) (int, []byte, error) {
	req, err := http.NewRequest(http.MethodPost, c.base+"/certify", bytes.NewReader(blob))
	if err != nil {
		return 0, nil, err
	}
	req.Header.Set("Content-Type", "application/zip")
	req.Header.Set("X-Registry-Token", c.token)

	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		return 0, nil, err
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)
	return resp.StatusCode, body, nil
}

func (c *Client) File(name string) (int, []byte, error) {
	resp, err := http.Get(c.base + "/files/" + name)
	if err != nil {
		return 0, nil, err
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)
	return resp.StatusCode, body, nil
}
