package htb.signetry.config;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.SecureRandom;

public final class AppConfig {

    private final int port;
    private final Path webFiles;
    private final Path pending;
    private final byte[] sealKey;
    private final byte[] registryInternalToken;

    public AppConfig() {
        this.port = Integer.parseInt(env("PORT", "1337"));
        this.webFiles = Paths.get(env("WEB_FILES", "/app/web/files"));
        this.pending = Paths.get(env("PENDING_DIR", "/app/pending"));
        String registryToken = System.getenv("REGISTRY_INTERNAL_TOKEN");
        if (registryToken == null || registryToken.isEmpty()) {
            throw new IllegalStateException("REGISTRY_INTERNAL_TOKEN is required");
        }
        this.registryInternalToken = registryToken.getBytes(StandardCharsets.UTF_8);
        this.sealKey = new byte[32];
        new SecureRandom().nextBytes(this.sealKey);
    }

    public void ensureDirs() throws IOException {
        Files.createDirectories(webFiles);
        Files.createDirectories(pending);
    }

    public int port() {
        return port;
    }

    public Path webFiles() {
        return webFiles;
    }

    public Path pending() {
        return pending;
    }

    public byte[] sealKey() {
        return sealKey;
    }

    public byte[] registryInternalToken() {
        return registryInternalToken;
    }

    private static String env(String key, String def) {
        String v = System.getenv(key);
        return (v == null || v.isEmpty()) ? def : v;
    }
}
