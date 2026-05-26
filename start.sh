#!/usr/bin/env bash
# Inicia la aplicación en segundo plano y guarda el PID en app.pid
set -e
PID_FILE="app.pid"
if [ -f "$PID_FILE" ]; then
  if kill -0 $(cat "$PID_FILE") 2>/dev/null; then
    echo "App ya está en ejecución con PID $(cat $PID_FILE)"
    exit 0
  else
    echo "Eliminando PID obsoleto"
    rm -f "$PID_FILE"
  fi
fi
nohup python3 app.py > app.log 2>&1 &
echo $! > "$PID_FILE"
echo "App iniciada con PID $(cat $PID_FILE)"
