package config

import (
	"os"
	"strings"
)

type Config struct {
	Port          string
	Listen        string
	RegistryURL   string
	RegistryToken string
	Shards        map[string]string
	StaticDir     string
}

func Load() Config {
	port := envOr("PORT", "1337")
	return Config{
		Port:          port,
		Listen:        envOr("GATEWAY_LISTEN", "0.0.0.0:"+port),
		RegistryURL:   envOr("REGISTRY_URL", "http://127.0.0.1:1338"),
		RegistryToken: os.Getenv("REGISTRY_INTERNAL_TOKEN"),
		Shards:        parseShards(envOr("REDIS_SHARDS", "")),
		StaticDir:     envOr("STATIC_DIR", "/app/web"),
	}
}

func parseShards(s string) map[string]string {
	out := map[string]string{}
	for _, part := range strings.Split(s, ",") {
		part = strings.TrimSpace(part)
		if part == "" {
			continue
		}
		if kv := strings.SplitN(part, "=", 2); len(kv) == 2 {
			out[kv[0]] = kv[1]
		}
	}
	if len(out) == 0 {
		out["shard0"] = "127.0.0.1:6379"
		out["shard1"] = "127.0.0.1:6380"
	}
	return out
}

func envOr(key, def string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return def
}
