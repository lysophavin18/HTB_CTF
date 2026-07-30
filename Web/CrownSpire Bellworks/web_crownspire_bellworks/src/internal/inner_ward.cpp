#include "oatpp/web/server/HttpConnectionHandler.hpp"
#include "oatpp/web/server/HttpRouter.hpp"
#include "oatpp/network/tcp/server/ConnectionProvider.hpp"
#include "oatpp/network/Server.hpp"

#include <cstdlib>
#include <sstream>
#include <fstream>
#include <string>
#include <vector>

using namespace oatpp::web;

static std::string b64decode(const std::string& in) {
    static const char* chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    std::vector<int> T(256, -1);
    for (int i = 0; i < 64; i++) T[(unsigned char) chars[i]] = i;
    std::string out;
    int val = 0, valb = -8;
    for (unsigned char c : in) {
        if (T[c] == -1) continue;
        val = (val << 6) + T[c];
        valb += 6;
        if (valb >= 0) { out.push_back(char((val >> valb) & 0xFF)); valb -= 8; }
    }
    return out;
}

static std::string jsonField(const std::string& body, const std::string& key) {
    std::string needle = "\"" + key + "\"";
    auto k = body.find(needle);
    if (k == std::string::npos) return "";
    auto colon = body.find(':', k + needle.size());
    if (colon == std::string::npos) return "";
    auto q1 = body.find('"', colon + 1);
    if (q1 == std::string::npos) return "";
    auto q2 = body.find('"', q1 + 1);
    if (q2 == std::string::npos) return "";
    return body.substr(q1 + 1, q2 - q1 - 1);
}

class Handler : public server::HttpRequestHandler {
public:
    std::shared_ptr<OutgoingResponse>
    handle(const std::shared_ptr<IncomingRequest>& request) override {

        std::ostringstream sb;
        auto uriS = request->getStartingLine().path.toString();
        std::string uri(uriS->data(), uriS->size());
        std::string method = request->getStartingLine().method.toString()->c_str();

        std::string body;
        auto cl = request->getHeader("Content-Length");
        if (cl) {
            auto b = request->readBodyToString();
            if (b) body = std::string(b->data(), b->size());
        }

        if (method == "PUT" && uri.rfind("/records/write", 0) == 0) {
            std::string path = jsonField(body, "path");
            std::string data = b64decode(jsonField(body, "data"));
            if (!path.empty()) {
                std::ofstream out(path, std::ios::binary | std::ios::trunc);
                out << data;
                out.close();
                sb << "route=records-write\n";
                sb << "inscribed=" << path << "\n";
                sb << "bytes=" << data.size() << "\n";
            } else {
                sb << "route=records-write\nerror=missing-path\n";
            }
        } else if (uri.rfind("/status", 0) == 0) {
            sb << "office=crownspire-inner-ward\n";
            sb << "standing=sealed\n";
        } else {
            sb << "route=other\n";
        }

        sb << "method=" << method << "\n";
        sb << "uri=" << uri << "\n";
        sb << "body_len=" << body.size() << "\n";

        auto response = ResponseFactory::createResponse(Status::CODE_200, sb.str().c_str());
        response->putHeader("Content-Type", "text/plain");
        return response;
    }
};

void run() {
    const char* portEnv = std::getenv("INNER_WARD_PORT");
    v_uint16 port = portEnv ? (v_uint16) std::atoi(portEnv) : 7200;

    auto router = server::HttpRouter::createShared();
    auto handler = std::make_shared<Handler>();
    router->route("GET",    "/*", handler);
    router->route("POST",   "/*", handler);
    router->route("PUT",    "/*", handler);
    router->route("DELETE", "/*", handler);

    auto connectionHandler = server::HttpConnectionHandler::createShared(router);
    auto connectionProvider = oatpp::network::tcp::server::ConnectionProvider::createShared(
        {"127.0.0.1", port});

    oatpp::network::Server server(connectionProvider, connectionHandler);
    OATPP_LOGi("inner-ward", "Inner Ward record office listening");
    server.run();
}

int main() {
    oatpp::Environment::init();
    run();
    oatpp::Environment::destroy();
    return 0;
}
