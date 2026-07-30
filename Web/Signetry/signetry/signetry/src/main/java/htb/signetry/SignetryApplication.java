package htb.signetry;

import com.sun.net.httpserver.HttpServer;
import htb.signetry.config.AppConfig;
import htb.signetry.controller.RegistryController;
import htb.signetry.model.ReferenceModel;
import htb.signetry.service.CertifierService;
import htb.signetry.service.SealService;

import java.net.InetSocketAddress;
import java.util.concurrent.Executors;

public final class SignetryApplication {

    public static void main(String[] args) throws Exception {
        AppConfig config = new AppConfig();
        config.ensureDirs();

        SealService sealService = new SealService(config);
        ReferenceModel reference = sealService.buildReference();
        System.out.println("[signetry] reference sealed: " + reference.seal());

        CertifierService certifier = new CertifierService(config);
        certifier.start();

        RegistryController controller = new RegistryController(config, sealService, certifier, reference);

        HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1", config.port()), 0);
        server.setExecutor(Executors.newFixedThreadPool(8));
        controller.register(server);
        server.start();
        System.out.println("[signetry] Registry listening on 127.0.0.1:" + config.port());
    }

    private SignetryApplication() {
    }
}
