#!/usr/bin/env python3
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import os

ROOT = "/var/www/wplan"
NO_CACHE = (
    "/",
    "/index.html",
    "/main.dart.js",
    "/flutter.js",
    "/flutter_bootstrap.js",
    "/flutter_service_worker.js",
    "/version.json",
    "/manifest.json",
    "/notif_sw.js",
    "/push_crypto.js",
)


class Handler(SimpleHTTPRequestHandler):
    def end_headers(self):
        path = self.path.split("?", 1)[0]
        if path in NO_CACHE or path.endswith(".html") or path.endswith(".js") or path.endswith(".json"):
            self.send_header("Cache-Control", "no-cache, no-store, must-revalidate")
            self.send_header("Pragma", "no-cache")
            self.send_header("Expires", "0")
        else:
            self.send_header("Cache-Control", "public, max-age=604800")
        super().end_headers()


if __name__ == "__main__":
    os.chdir(ROOT)
    ThreadingHTTPServer(("127.0.0.1", 8080), Handler).serve_forever()
