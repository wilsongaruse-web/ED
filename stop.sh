#!/usr/bin/env bash
set -e
PID_FILE="app.pid"
if [ ! -f "$PID_FILE" ]; then
  echo "No se encontró app.pid. ¿La app está en ejecución?"
  exit 1
fi
PID=$(cat "$PID_FILE")
if kill -0 "$PID" 2>/dev/null; then
  kill "$PID"
  echo "Detenido PID $PID"
  rm -f "$PID_FILE"
else
  echo "El proceso $PID no está en ejecución. Eliminando PID file." 
  rm -f "$PID_FILE"
fi
