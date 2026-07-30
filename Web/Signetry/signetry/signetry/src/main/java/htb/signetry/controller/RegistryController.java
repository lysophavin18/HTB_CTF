package htb.signetry.controller;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import htb.signetry.config.AppConfig;
import htb.signetry.model.ReferenceModel;
import htb.signetry.service.CertifierService;
import htb.signetry.service.SealService;
import htb.signetry.web.Http;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.LinkedHashMap;
import java.util.Map;

public final class RegistryController {

    private final AppConfig config;
    private final SealService seal;
    private final CertifierService certifier;
    private final ReferenceModel reference;

    public RegistryController(AppConfig config, SealService seal,
                              CertifierService certifier, ReferenceModel reference) {
        this.config = config;
        this.seal = seal;
        this.certifier = certifier;
        this.reference = reference;
    }

    public void register(HttpServer server) {
        server.createContext("/", this::index);
        server.createContext("/reference", this::reference);
        server.createContext("/publish", this::publish);
        server.createContext("/certify", this::certify);
        server.createContext("/files/", this::files);
    }

    private void index(HttpExchange ex) throws IOException {
        Http.text(ex, 200, "text/html",
                "<!doctype html><html><head><title>Signetry — Model Registry</title></head><body>"
                        + "<h1>Signetry</h1>"
                        + "<p>The realm's model registry. Publishers submit a sealed model; the Registry"
                        + " certifies the Brine Seal and the certifier renders a preview.</p>"
                        + "<h3>API</h3><ul>"
                        + "<li><code>GET  /reference</code> — fetch the reference seal-model (seal in <code>X-Seal</code>)</li>"
                        + "<li><code>POST /publish</code> — body: model zip; header <code>X-Seal: &lt;hex&gt;</code></li>"
                        + "<li><code>GET  /files/{name}</code> — published preview artifacts</li>"
                        + "</ul></body></html>");
    }

    private void reference(HttpExchange ex) throws IOException {
        if (!Http.is(ex, "GET")) {
            Http.text(ex, 405, "text/plain", "method not allowed");
            return;
        }
        Map<String, String> headers = new LinkedHashMap<>();
        headers.put("Content-Disposition", "attachment; filename=reference-model.zip");
        headers.put("X-Seal", reference.seal());
        Http.bytes(ex, 200, "application/zip", reference.bytes(), headers);
    }

    private void publish(HttpExchange ex) throws IOException {
        if (!Http.is(ex, "POST")) {
            Http.text(ex, 405, "text/plain", "method not allowed");
            return;
        }
        byte[] model = Http.readBody(ex);
        String presented = Http.header(ex, "X-Seal");
        if (presented == null) {
            Http.text(ex, 400, "text/plain", "missing X-Seal");
            return;
        }
        if (!seal.verify(model, presented)) {
            Http.text(ex, 403, "text/plain", "invalid Brine Seal");
            return;
        }
        accept(ex, model, "certified");
    }

    private void certify(HttpExchange ex) throws IOException {
        if (!Http.is(ex, "POST")) {
            Http.text(ex, 405, "text/plain", "method not allowed");
            return;
        }

        String presented = Http.header(ex, "X-Registry-Token");
        byte[] candidate = presented == null
                ? new byte[0]
                : presented.getBytes(StandardCharsets.UTF_8);
        boolean present = presented != null && !presented.isEmpty();
        boolean valid = MessageDigest.isEqual(config.registryInternalToken(), candidate);
        if (!present || !valid) {
            Http.text(ex, 403, "text/plain", "registry authentication failed");
            return;
        }

        accept(ex, Http.readBody(ex), "accepted");
    }

    private void accept(HttpExchange ex, byte[] model, String status) throws IOException {
        try {
            String id = certifier.accept(model);
            if (id == null) {
                Http.text(ex, 422, "text/plain", "model failed validation");
                return;
            }
            Http.text(ex, 202, "application/json",
                    "{\"id\":\"" + id + "\",\"status\":\"" + status + "\",\"preview\":\"queued\"}");
        } catch (Exception e) {
            Http.text(ex, 500, "text/plain", "registry error");
        }
    }

    private void files(HttpExchange ex) throws IOException {
        String name = ex.getRequestURI().getPath().substring("/files/".length());
        Path p = config.webFiles().resolve(name).normalize();
        if (!p.startsWith(config.webFiles()) || !Files.isRegularFile(p)) {
            Http.text(ex, 404, "text/plain", "not found");
            return;
        }
        Http.bytes(ex, 200, "application/octet-stream", Files.readAllBytes(p), null);
    }
}
