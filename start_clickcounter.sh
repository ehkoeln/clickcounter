#!/data/data/com.termux/files/usr/bin/bash
# start_clickcounter.sh 2025-08-16T12:00:00
# Startet einen HTTP-Server für ClickCounter und öffnet counter.html im Browser

# Port definieren
PORT=8000

# Prüfen, ob bereits ein Server läuft und ggf. beenden
PID=$(lsof -t -i:$PORT)
if [ -n "$PID" ]; then
    echo "Beende laufenden Server auf Port $PORT (PID $PID)..."
    kill $PID
    sleep 1
fi

# HTTP-Server starten
echo "Starte HTTP-Server auf Port $PORT..."
termux-open-url "http://localhost:$PORT/counter.html" &
python3 -m http.server $PORT &

echo "Server läuft. Öffne counter.html im Browser."

# Ende start_clickcounter.sh
