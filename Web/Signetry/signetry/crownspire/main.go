package main

import (
	"log"

	"github.com/gin-gonic/gin"

	"crownspire/internal/auth"
	"crownspire/internal/config"
	"crownspire/internal/handler"
	"crownspire/internal/registry"
	"crownspire/internal/store"
)

func main() {
	cfg := config.Load()
	if cfg.RegistryToken == "" {
		log.Fatal("REGISTRY_INTERNAL_TOKEN is required")
	}

	authn := auth.New()

	drafts := store.New(cfg.Shards)
	reg := registry.New(cfg.RegistryURL, cfg.RegistryToken)
	h := handler.New(drafts, reg, cfg.StaticDir, authn)

	gin.SetMode(gin.ReleaseMode)
	r := gin.New()
	r.Use(gin.Recovery())
	r.Use(handler.SecurityHeaders())
	_ = r.SetTrustedProxies([]string{"127.0.0.1", "::1"})
	h.Routes(r)

	_ = r.Run(cfg.Listen)
}
