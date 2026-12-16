#!/usr/bin/env bash
# 本地启动：bash start.sh  然后打开提示的地址
cd "$(dirname "$0")" || exit 1
PORT=8080
URL="http://localhost:$PORT/night.html"
echo "Mochi Christmas Tree -> $URL"
( sleep 1; command -v open >/dev/null && open "$URL"; command -v xdg-open >/dev/null && xdg-open "$URL" ) >/dev/null 2>&1 &
exec python3 -m http.server "$PORT"
