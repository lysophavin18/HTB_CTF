package htb.signetry.web;

import com.sun.net.httpserver.HttpExchange;
import htb.signetry.util.IO;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Map;

public final class Http {

    public static byte[] readBody(HttpExchange ex) throws IOException {
        return IO.readAll(ex.getRequestBody());
    }

    public static String header(HttpExchange ex, String name) {
        return ex.getRequestHeaders().getFirst(name);
    }

    public static boolean is(HttpExchange ex, String method) {
        return method.equals(ex.getRequestMethod());
    }

    public static void text(HttpExchange ex, int code, String ctype, String body) throws IOException {
        send(ex, code, ctype, body.getBytes(StandardCharsets.UTF_8), null);
    }

    public static void bytes(HttpExchange ex, int code, String ctype, byte[] data,
                             Map<String, String> extraHeaders) throws IOException {
        send(ex, code, ctype, data, extraHeaders);
    }

    private static void send(HttpExchange ex, int code, String ctype, byte[] data,
                             Map<String, String> extraHeaders) throws IOException {
        ex.getResponseHeaders().set("Content-Type", ctype);
        if (extraHeaders != null) {
            extraHeaders.forEach((k, v) -> ex.getResponseHeaders().set(k, v));
        }
        ex.sendResponseHeaders(code, data.length);
        try (OutputStream os = ex.getResponseBody()) {
            os.write(data);
        }
    }

    private Http() {
    }
}
