package handler

import (
	"crypto/sha256"
	"encoding/hex"
)

type modelMeta struct {
	Name        string        `json:"name"`
	Framework   string        `json:"framework"`
	Description string        `json:"description"`
	Maintainer  string        `json:"maintainer"`
	Latest      string        `json:"latest_version"`
	Stage       string        `json:"stage"`
	Updated     string        `json:"updated"`
	Versions    []versionMeta `json:"versions,omitempty"`
}

const platformMaintainer = "dms@htb.com"

type versionMeta struct {
	Version   string   `json:"version"`
	Stage     string   `json:"stage"`
	Scan      string   `json:"scan"`
	Created   string   `json:"created"`
	Size      string   `json:"size"`
	Digest    string   `json:"digest"`
	Artifacts []string `json:"artifacts"`
}

var canonicalArtifacts = []string{"configuration.json", "coefficients.bin"}

var seedModels = []modelMeta{
	{
		Name: "fraud-detector", Framework: "DL4J",
		Description: "Gradient-boosted fraud scorer for payment authorizations.",
		Maintainer:  platformMaintainer,
		Latest:      "v7", Stage: "deployed", Updated: "3 days ago",
		Versions: []versionMeta{
			{"v7", "deployed", "passed", "3 days ago", "1.8 MB", "9f2a1c47d0b3", canonicalArtifacts},
			{"v6", "approved", "passed", "16 days ago", "1.8 MB", "4be90a17c221", canonicalArtifacts},
			{"v5", "rejected", "findings", "28 days ago", "2.0 MB", "771e0c9ab455", canonicalArtifacts},
		},
	},
	{
		Name: "churn-propensity", Framework: "DL4J",
		Description: "Customer churn-propensity model, retrained monthly.",
		Maintainer:  platformMaintainer,
		Latest:      "v3", Stage: "deployed", Updated: "12 days ago",
		Versions: []versionMeta{
			{"v3", "deployed", "passed", "12 days ago", "624 KB", "a1c8f0927d64", canonicalArtifacts},
			{"v2", "approved", "passed", "41 days ago", "612 KB", "0d4471aa9e10", canonicalArtifacts},
		},
	},
	{
		Name: "vision-defect-net", Framework: "DL4J",
		Description: "CNN for surface-defect detection on the assembly line.",
		Maintainer:  platformMaintainer,
		Latest:      "v12", Stage: "approved", Updated: "1 day ago",
		Versions: []versionMeta{
			{"v12", "approved", "passed", "1 day ago", "14.2 MB", "c70b1d8e3a92", canonicalArtifacts},
			{"v11", "deployed", "passed", "9 days ago", "14.2 MB", "55aa20c1f7e8", canonicalArtifacts},
		},
	},
}

func findSeedModel(name string) *modelMeta {
	for i := range seedModels {
		if seedModels[i].Name == name {
			return &seedModels[i]
		}
	}
	return nil
}

func digest(token string) string {
	sum := sha256.Sum256([]byte(token))
	return hex.EncodeToString(sum[:])[:12]
}
