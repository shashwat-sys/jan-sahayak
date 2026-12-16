#!/bin/bash
# Jan Sahayak — double-click this file to run the demo.
#
# Chrome blocks the microphone on file:// URLs, so the app has to be served over
# http. This serves it on 127.0.0.1 and opens Chrome there.

set -u
cd "$(dirname "$0")" || exit 1

SRC="$(pwd)/index.html"
if [ ! -f "$SRC" ]; then
  echo ""
  echo "  index.html is not next to this file. Keep both in the same folder."
  echo ""
  read -r -p "  Press Return to close. " _
  exit 1
fi

# If a Jan Sahayak server is already up on one of our ports, don't start a
# second one — just bring the browser to it. That makes double-clicking this
# file mean "open the demo", whether or not it is already running, and stops
# a pile of half-forgotten servers accumulating on 8080, 8081, 8082...
for P in 8080 8081 8082 8083 8084 8085; do
  # Match a marker only the CURRENT build has. An older server left running on
  # 8080 also answers to "Jan Sahayak", and reusing it would silently serve the
  # build with the bugs in it.
  if curl -s --max-time 1 "http://127.0.0.1:$P/" 2>/dev/null | grep -q "PENSION_QA"; then
    URL="http://localhost:$P/"
    echo ""
    echo "  Jan Sahayak is already running on $URL"
    echo "  Bringing Chrome to it. This window will close."
    echo ""
    open -a "Google Chrome" "$URL" 2>/dev/null \
      || open -a "Microsoft Edge" "$URL" 2>/dev/null \
      || open "$URL"
    sleep 1
    exit 0
  fi
done

PORT=8080
while nc -z 127.0.0.1 "$PORT" >/dev/null 2>&1; do PORT=$((PORT + 1)); done
URL="http://localhost:$PORT/"

open_browser() {
  ( sleep 1.5
    open -a "Google Chrome" "$URL" 2>/dev/null \
      || open -a "Microsoft Edge" "$URL" 2>/dev/null \
      || open "$URL" ) &
}

banner() {
  echo ""
  echo "  ┌──────────────────────────────────────────────┐"
  echo "  │  Jan Sahayak — demo running                  │"
  echo "  └──────────────────────────────────────────────┘"
  echo ""
  echo "  Open:   $URL"
  echo "  Served by: $1"
  echo ""
  echo "  • Allow the microphone when Chrome asks."
  echo "  • Use localhost, not this Mac's network address —"
  echo "    Chrome blocks the mic on a plain IP."
  echo "  • Keep this window open while you demo."
  echo "  • Press Ctrl-C here to stop."
  echo ""
}

# python3 on a Mac without the Command Line Tools is a stub that errors out, so
# test that it actually runs rather than just that the name resolves.
# Serve index.html and nothing else, re-read from disk on every request. A plain
# directory server would list this whole folder — budgets, concept notes, donor
# material — and serving a snapshot copy would mean restarting after every edit.
if command -v python3 >/dev/null 2>&1 && python3 -c "pass" >/dev/null 2>&1; then
  banner "python3"
  open_browser
  exec python3 -c '
import http.server, sys
PATH, PORT = sys.argv[1], int(sys.argv[2])
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith("/favicon"):
            self.send_response(404); self.end_headers(); return
        try:
            data = open(PATH, "rb").read()
        except OSError as e:
            self.send_response(500); self.end_headers()
            self.wfile.write(str(e).encode()); return
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers(); self.wfile.write(data)
    def log_message(self, *a): pass
print("  ready — reload the page to pick up any edit to index.html\n")
http.server.HTTPServer(("127.0.0.1", PORT), H).serve_forever()
' "$SRC" "$PORT"
fi

if command -v node >/dev/null 2>&1; then
  banner "node"
  open_browser
  exec node -e '
    const http=require("http"), fs=require("fs");
    const file=process.argv[1], port=Number(process.argv[2]);
    http.createServer((req,res)=>{
      res.writeHead(200,{"Content-Type":"text/html; charset=utf-8","Cache-Control":"no-store"});
      fs.createReadStream(file).pipe(res);
    }).listen(port,"127.0.0.1");
  ' "$SRC" "$PORT"
fi

if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
  banner "docker"
  open_browser
  exec docker run --rm -p "$PORT:80" \
    -v "$SRC:/usr/share/nginx/html/index.html:ro" \
    nginx:1.27-alpine
fi

echo ""
echo "  Could not find a way to serve the file."
echo ""
echo "  This Mac has no working python3, no node and no running Docker."
echo "  Any one of these fixes it:"
echo ""
echo "    1.  Install Apple's command line tools, then run this again:"
echo "          xcode-select --install"
echo ""
echo "    2.  Install Node:   https://nodejs.org"
echo ""
echo "    3.  Start Docker Desktop, then run this again."
echo ""
read -r -p "  Press Return to close. " _
