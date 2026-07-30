package htb.signetry.service;

import htb.signetry.config.AppConfig;
import org.deeplearning4j.nn.multilayer.MultiLayerNetwork;
import org.deeplearning4j.util.DL4JModelValidator;
import org.deeplearning4j.util.ModelSerializer;
import org.nd4j.common.validation.ValidationResult;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.UUID;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

public final class CertifierService {

    private final AppConfig config;
    private final BlockingQueue<Path> queue = new LinkedBlockingQueue<>();

    public CertifierService(AppConfig config) {
        this.config = config;
    }

    public void start() {
        Thread t = new Thread(this::run, "registry-certifier");
        t.setDaemon(true);
        t.start();
    }

    public String accept(byte[] model) throws IOException {
        Path tmp = Files.createTempFile(config.pending(), "intake-", ".zip");
        Files.write(tmp, model);

        ValidationResult vr = DL4JModelValidator.validateMultiLayerNetwork(tmp.toFile());
        if (vr == null || !vr.isValid()) {
            Files.deleteIfExists(tmp);
            return null;
        }

        String id = UUID.randomUUID().toString().substring(0, 8);
        Path certified = config.pending().resolve("certified-" + id + ".zip");
        Files.move(tmp, certified);
        queue.add(certified);
        return id;
    }

    private void run() {
        while (true) {
            Path model;
            try {
                model = queue.take();
            } catch (InterruptedException ie) {
                return;
            }
            try {

                MultiLayerNetwork net = ModelSerializer.restoreMultiLayerNetwork(model.toFile(), false);
                System.out.println("[certifier] previewed model params=" + net.numParams());
            } catch (Throwable t) {

                System.out.println("[certifier] preview failed: " + t.getClass().getSimpleName());
            } finally {
                try {
                    Files.deleteIfExists(model);
                } catch (IOException ignored) {
                }
            }
        }
    }
}
