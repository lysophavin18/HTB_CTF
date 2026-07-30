package handler

import (
	"crypto/rand"
	"crypto/subtle"
	"encoding/hex"
	"io"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"strings"

	"github.com/gin-gonic/gin"

	"crownspire/internal/appeals"
	"crownspire/internal/auth"
	"crownspire/internal/dispatch"
	"crownspire/internal/registry"
	"crownspire/internal/review"
	"crownspire/internal/store"
)

const reviewQueuePath = "/admin"

type Handler struct {
	drafts    *store.Drafts
	registry  *registry.Client
	staticDir string
	authn     *auth.Authenticator
	appeals   *appeals.Store
	bots      *dispatch.Queue
	attest    string
}

func New(drafts *store.Drafts, reg *registry.Client, staticDir string, authn *auth.Authenticator) *Handler {
	b := make([]byte, 32)
	_, _ = rand.Read(b)
	return &Handler{drafts: drafts, registry: reg, staticDir: staticDir, authn: authn, appeals: appeals.New(), bots: dispatch.New(), attest: hex.EncodeToString(b)}
}

func (h *Handler) Routes(r *gin.Engine) {

	r.GET("/api/whoami", h.WhoAmI)
	r.POST("/api/register", h.Register)
	r.POST("/api/login", h.Login)
	r.POST("/api/logout", h.Logout)
	r.POST("/auth/password/recover", h.Recover)
	r.POST("/auth/password/update", h.ResetPassword)

	reads := r.Group("/", h.authn.RequireSession())
	reads.GET("/api/models", h.Models)
	reads.GET("/api/models/:name", h.Model)
	reads.GET("/api/versions/:token", h.Version)

	writes := r.Group("/", h.authn.RequireMaintainer())
	writes.POST("/stage", h.Stage)
	writes.POST("/seal", h.Seal)
	writes.POST("/withdraw", h.Withdraw)
	writes.POST("/api/appeals", h.SubmitAppeal)
	writes.POST("/api/attachments", h.Upload)

	review := r.Group("/", h.authn.RequireAppealReview())
	review.GET("/api/appeals", h.ListAppeals)

	credentialAdmin := r.Group("/", h.authn.RequireCredentialReissue())
	credentialAdmin.POST("/admin/credential/reset", h.AdminReset)

	finalization := r.Group("/", h.authn.RequireModelFinalize())
	finalization.POST("/finalize", h.Finalize)

	internal := r.Group("/internal", loopbackOnly())
	internal.GET("/dispatch", h.Dispatch)
	internal.POST("/dispatch", h.Dispatch)
	internal.GET("/queue", h.BotQueue)

	r.Static("/assets", filepath.Join(h.staticDir, "assets"))
	r.NoRoute(func(c *gin.Context) {
		if c.Request.Method == http.MethodGet {
			c.File(filepath.Join(h.staticDir, "index.html"))
			return
		}
		c.JSON(http.StatusNotFound, gin.H{"error": "not found"})
	})
}

func (h *Handler) Stage(c *gin.Context) {
	model, err := io.ReadAll(c.Request.Body)
	if err != nil || len(model) == 0 {
		c.JSON(400, gin.H{"error": "empty model body"})
		return
	}
	token := randToken()
	if err := h.drafts.Stage(c.Request.Context(), token, model); err != nil {
		c.JSON(500, gin.H{"error": "stage failed"})
		return
	}
	c.JSON(200, gin.H{"token": token, "status": "staged"})
}

func (h *Handler) Seal(c *gin.Context) {
	var req struct{ Token string }
	if err := c.BindJSON(&req); err != nil || req.Token == "" {
		c.JSON(400, gin.H{"error": "bad request"})
		return
	}
	ctx := c.Request.Context()
	blob, err := h.drafts.Blob(ctx, req.Token)
	if err != nil || len(blob) == 0 {
		c.JSON(404, gin.H{"error": "no such model"})
		return
	}

	if att := c.GetHeader("X-Seal-Attestation"); att != "" &&
		subtle.ConstantTimeCompare([]byte(att), []byte(h.attest)) == 1 {
		_ = h.drafts.ClearMarkers(ctx, req.Token)
		c.JSON(200, gin.H{"status": "sealed"})
		return
	}
	if ok, findings := review.Review(blob); !ok {
		c.JSON(403, gin.H{"error": "rejected: only canonical models may be sealed", "findings": findings})
		return
	}
	_ = h.drafts.ClearMarkers(ctx, req.Token)
	c.JSON(200, gin.H{"status": "sealed"})
}

func (h *Handler) Withdraw(c *gin.Context) {
	var req struct{ Token string }
	if err := c.BindJSON(&req); err != nil || req.Token == "" {
		c.JSON(400, gin.H{"error": "bad request"})
		return
	}
	removed, _ := h.drafts.Withdraw(c.Request.Context(), req.Token)
	c.JSON(200, gin.H{"status": "withdrawn", "removed": removed})
}

func (h *Handler) Finalize(c *gin.Context) {
	var req struct{ Token string }
	if err := c.BindJSON(&req); err != nil || req.Token == "" {
		c.JSON(400, gin.H{"error": "bad request"})
		return
	}
	ctx := c.Request.Context()
	blob, err := h.drafts.Blob(ctx, req.Token)
	if err != nil || len(blob) == 0 {
		c.JSON(404, gin.H{"error": "no such model"})
		return
	}
	if !h.drafts.Sealed(ctx, req.Token) {
		c.JSON(403, gin.H{"error": "model is not sealed"})
		return
	}
	status, body, err := h.registry.Certify(blob)
	if err != nil {
		c.JSON(502, gin.H{"error": "registry unreachable"})
		return
	}
	c.Data(status, "application/json", body)
}

func (h *Handler) SubmitAppeal(c *gin.Context) {
	var req struct {
		Body string `json:"body"`
	}
	if err := c.BindJSON(&req); err != nil || req.Body == "" {
		c.JSON(400, gin.H{"error": "an appeal body is required"})
		return
	}
	ap := h.appeals.Add(h.authn.Identify(c).Sub, req.Body)
	c.JSON(200, gin.H{"id": ap.ID, "status": "submitted for review"})
}

func (h *Handler) ListAppeals(c *gin.Context) {
	c.JSON(200, gin.H{"appeals": h.appeals.List()})
}

func (h *Handler) AdminReset(c *gin.Context) {
	var req struct {
		UID         string `json:"uid"`
		NewPassword string `json:"new_password"`
	}
	if err := c.BindJSON(&req); err != nil || req.UID == "" || req.NewPassword == "" {
		c.JSON(400, gin.H{"error": "uid and new_password are required"})
		return
	}
	actor := h.authn.Identify(c)
	err := h.authn.ReissueCredential(actor.Sub, req.UID, req.NewPassword)
	if err == auth.ErrCredentialReissueForbidden {
		c.JSON(http.StatusForbidden, gin.H{"error": "credential reissue forbidden"})
		return
	}
	if err != nil {
		c.JSON(400, gin.H{"error": "credential reissue failed"})
		return
	}
	c.JSON(200, gin.H{"status": "credential reissued", "uid": req.UID})
}

func (h *Handler) Upload(c *gin.Context) {
	name := filepath.Base(strings.TrimSpace(c.Query("name")))
	if name == "" || name == "." || name == ".." || !safeName(name) {
		c.JSON(400, gin.H{"error": "invalid attachment name"})
		return
	}
	dir := os.Getenv("UPLOAD_DIR")
	if dir == "" {
		dir = "/var/www/uploads"
	}
	body, err := io.ReadAll(io.LimitReader(c.Request.Body, 1<<20))
	if err != nil || len(body) == 0 {
		c.JSON(400, gin.H{"error": "empty attachment"})
		return
	}
	if err := os.WriteFile(filepath.Join(dir, name), body, 0o644); err != nil {
		c.JSON(500, gin.H{"error": "could not store attachment"})
		return
	}
	c.JSON(200, gin.H{"path": "/uploads/" + name})
}

func safeName(s string) bool {
	if len(s) > 64 {
		return false
	}
	for _, r := range s {
		ok := (r >= 'a' && r <= 'z') || (r >= 'A' && r <= 'Z') ||
			(r >= '0' && r <= '9') || r == '.' || r == '_' || r == '-'
		if !ok {
			return false
		}
	}
	return true
}

func loopbackOnly() gin.HandlerFunc {
	return func(c *gin.Context) {
		ip := net.ParseIP(c.RemoteIP())
		if ip == nil || !ip.IsLoopback() {
			c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": "internal endpoint"})
			return
		}
		c.Next()
	}
}

func (h *Handler) Dispatch(c *gin.Context) {
	h.bots.Enqueue(reviewQueuePath)
	c.JSON(http.StatusAccepted, gin.H{"status": "queued for review"})
}

func (h *Handler) BotQueue(c *gin.Context) {
	if tok := os.Getenv("WARDEN_QUEUE_TOKEN"); tok != "" && c.GetHeader("X-Warden-Token") != tok {
		c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": "forbidden"})
		return
	}
	c.JSON(http.StatusOK, gin.H{"paths": h.bots.Drain()})
}

func (h *Handler) WhoAmI(c *gin.Context) {
	id := h.authn.Identify(c)
	c.JSON(http.StatusOK, gin.H{"sub": id.Sub, "role": id.Role})
}

func (h *Handler) Login(c *gin.Context) {
	var req struct {
		Login    string `json:"login" form:"login"`
		Password string `json:"password" form:"password"`
	}
	_ = c.ShouldBind(&req)
	sid, ok := h.authn.Login(req.Login, req.Password)
	if !ok {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "invalid login or password"})
		return
	}
	c.SetCookie("cs_session", sid, 3600, "/", "", false, true)
	c.JSON(http.StatusOK, gin.H{"session": sid, "user": req.Login})
}

func (h *Handler) Register(c *gin.Context) {
	var req struct {
		Login    string `json:"login" form:"login"`
		Password string `json:"password" form:"password"`
	}
	_ = c.ShouldBind(&req)
	if err := h.authn.Register(req.Login, req.Password); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}
	sid, _ := h.authn.Login(req.Login, req.Password)
	c.SetCookie("cs_session", sid, 3600, "/", "", false, true)
	c.JSON(http.StatusOK, gin.H{"session": sid, "user": req.Login})
}

func (h *Handler) Logout(c *gin.Context) {
	if sid := c.GetHeader("Authorization"); sid != "" {
		h.authn.Logout(sid)
	}
	if ck, err := c.Cookie("cs_session"); err == nil {
		h.authn.Logout(ck)
	}
	c.SetCookie("cs_session", "", -1, "/", "", false, true)
	c.JSON(http.StatusOK, gin.H{"status": "logged out"})
}

func (h *Handler) Recover(c *gin.Context) {
	c.JSON(http.StatusServiceUnavailable, gin.H{
		"error": "Password-reset email delivery is temporarily under maintenance. Please try again later or contact your platform administrator.",
	})
}

func (h *Handler) ResetPassword(c *gin.Context) {
	var req struct {
		Token       string `json:"reset_password_token" form:"reset_password_token"`
		NewPassword string `json:"new_password" form:"new_password"`
	}
	_ = c.ShouldBind(&req)
	uid, err := h.authn.ResetPassword(req.Token, req.NewPassword)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid or expired reset token"})
		return
	}
	c.JSON(http.StatusOK, gin.H{"status": "password updated", "user": uid})
}

func (h *Handler) Models(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{"models": seedModels})
}

func (h *Handler) Model(c *gin.Context) {
	m := findSeedModel(c.Param("name"))
	if m == nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "no such model"})
		return
	}
	c.JSON(http.StatusOK, m)
}

func (h *Handler) Version(c *gin.Context) {
	token := c.Param("token")
	blobExists, pending := h.drafts.Status(c.Request.Context(), token)

	stage := "discarded"
	if blobExists {
		if pending {
			stage = "pending_scan"
		} else {
			stage = "approved"
		}
	}
	c.JSON(http.StatusOK, gin.H{
		"handle":    token,
		"stage":     stage,
		"exists":    blobExists,
		"framework": "DL4J",
		"artifacts": canonicalArtifacts,
		"digest":    digest(token),
		"source":    "Manual upload",
	})
}

func randToken() string {
	b := make([]byte, 12)
	_, _ = rand.Read(b)
	return hex.EncodeToString(b)
}
