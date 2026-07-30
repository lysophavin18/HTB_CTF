package review

import (
	"archive/zip"
	"bytes"
	"encoding/binary"
)

var canonical = map[string]bool{"configuration.json": true, "coefficients.bin": true}

func Review(blob []byte) (bool, []string) {
	r, err := zip.NewReader(bytes.NewReader(blob), int64(len(blob)))
	if err != nil {
		return false, []string{"the upload is not a valid model archive (.zip)"}
	}

	var findings []string
	flagged := map[string]bool{}
	hasConfig, hasCoeff := false, false
	mark := func(name string) {
		switch name {
		case "configuration.json":
			hasConfig = true
		case "coefficients.bin":
			hasCoeff = true
		default:
			if name != "" && !flagged[name] {
				flagged[name] = true
				findings = append(findings, "unexpected artifact "+name+" is not permitted in a serving bundle")
			}
		}
	}

	for _, f := range r.File {
		mark(f.Name)
	}
	for _, name := range localEntryNames(blob) {
		mark(name)
	}

	if !hasConfig {
		findings = append(findings, "missing required artifact configuration.json")
	}
	if !hasCoeff {
		findings = append(findings, "missing required artifact coefficients.bin")
	}
	return len(findings) == 0, findings
}

func localEntryNames(blob []byte) []string {
	marker := []byte{0x50, 0x4b, 0x03, 0x04}
	var names []string
	for i := 0; i+30 <= len(blob); {
		j := bytes.Index(blob[i:], marker)
		if j < 0 {
			break
		}
		p := i + j
		if p+30 > len(blob) {
			break
		}
		nameLen := int(binary.LittleEndian.Uint16(blob[p+26:]))
		end := p + 30 + nameLen
		if nameLen > 0 && nameLen <= 256 && end <= len(blob) && printableName(blob[p+30:end]) {
			names = append(names, string(blob[p+30:end]))
		}
		i = p + 4
	}
	return names
}

func printableName(b []byte) bool {
	for _, c := range b {
		if c < 0x20 || c == 0x7f {
			return false
		}
	}
	return true
}

func Clean(blob []byte) bool {
	ok, _ := Review(blob)
	return ok
}
