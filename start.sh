#!/usr/bin/env bash
# Startet einen lokalen Webserver für die Seite und öffnet sie im Browser (macOS und Linux).
# ADR 0006: Kartenkacheln von tile.openstreetmap.org brauchen einen Referer. Öffnet man index.html
# direkt als Datei (file://), schickt der Browser keinen, und die Kacheln laden nicht (Karte: Idee 0007).
cd "$(dirname "$0")" || exit 1
PORT=8769  # ADR 0006: 8765, 8767 und 8768 sind in anderen devland-Projekten vergeben
URL="http://localhost:$PORT"
case "$(uname)" in
  Darwin) OPEN=open ;;
  *) if command -v xdg-open >/dev/null 2>&1; then OPEN=xdg-open; else OPEN=""; fi ;;
esac
oeffnen() { if [[ -n "$OPEN" ]]; then "$OPEN" "$URL" >/dev/null 2>&1; else echo "Bitte im Browser öffnen: $URL"; fi; }

# Läuft der Server schon (z. B. in einem anderen Terminal), nur die Seite öffnen
if python3 -c "import socket,sys; sys.exit(socket.socket().connect_ex(('127.0.0.1',$PORT)))"; then
  oeffnen; exit 0
fi

echo "RennsteigFelsen: $URL  (beenden mit Strg+C)"
(sleep 0.5; oeffnen) &
# Nur lokal erreichbar, nicht im Netzwerk
exec python3 -m http.server "$PORT" --bind 127.0.0.1
