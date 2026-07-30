package htb.signetry.service;

import htb.signetry.config.AppConfig;
import htb.signetry.model.ReferenceModel;
import htb.signetry.util.IO;
import org.deeplearning4j.nn.conf.MultiLayerConfiguration;
import org.deeplearning4j.nn.conf.NeuralNetConfiguration;
import org.deeplearning4j.nn.conf.layers.OutputLayer;
import org.deeplearning4j.nn.multilayer.MultiLayerNetwork;
import org.deeplearning4j.util.ModelSerializer;
import org.nd4j.linalg.activations.Activation;
import org.nd4j.linalg.lossfunctions.LossFunctions;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;

public final class SealService {

    private final byte[] key;

    public SealService(AppConfig config) {
        this.key = config.sealKey();
    }

    public String computeSeal(byte[] modelZip) {
        try {
            byte[] config = IO.zipEntry(modelZip, "configuration.json");
            byte[] coeff = IO.zipEntry(modelZip, "coefficients.bin");
            if (config == null || coeff == null) {
                return null;
            }
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(key, "HmacSHA256"));
            mac.update(config);
            mac.update(coeff);
            return String.format("%064x", new BigInteger(1, mac.doFinal()));
        } catch (Exception e) {
            throw new IllegalStateException("seal computation failed", e);
        }
    }

    public boolean verify(byte[] modelZip, String presented) {
        String expect = computeSeal(modelZip);
        return expect != null && MessageDigest.isEqual(
                expect.getBytes(StandardCharsets.UTF_8),
                presented.trim().getBytes(StandardCharsets.UTF_8));
    }

    public ReferenceModel buildReference() throws Exception {
        MultiLayerConfiguration conf = new NeuralNetConfiguration.Builder()
                .list()
                .layer(new OutputLayer.Builder(LossFunctions.LossFunction.MSE)
                        .nIn(4).nOut(2).activation(Activation.IDENTITY).build())
                .build();
        MultiLayerNetwork net = new MultiLayerNetwork(conf);
        net.init();

        Path tmp = Files.createTempFile("reference-", ".zip");
        ModelSerializer.writeModel(net, tmp.toFile(), false);
        byte[] bytes = Files.readAllBytes(tmp);
        Files.deleteIfExists(tmp);

        return new ReferenceModel(bytes, computeSeal(bytes));
    }
}
