# Proyecto ED

Instrucciones rápidas para iniciar y detener la aplicación Flask incluida en este repositorio.

Requisitos
- Python 3
- Dependencias listadas en tu entorno (Flask, etc.)

Archivos importantes
- `app.py` - aplicación Flask principal
- `start.sh` - script para iniciar la app en background (genera `app.pid` y `app.log`)
- `stop.sh` - script para detener la app usando `app.pid`

Uso
1. Hacer ejecutables los scripts (solo la primera vez):

```
chmod +x start.sh stop.sh
```

2. Iniciar la app en background:

```
./start.sh
```

3. Ver logs:

```
tail -f app.log
```

4. Detener la app:

```
./stop.sh
```

Variables de entorno recomendadas
- `SECRET_KEY` — clave secreta de Flask (fallback: "clave_secreta_segura")
- `FLASK_HOST` — host (por defecto `0.0.0.0`)
- `FLASK_PORT` — puerto (por defecto `5000`)
- `FLASK_DEBUG` — `1`/`true` para debug (por defecto `false`)

Ejemplo (ejecutar en la misma terminal para modo interactivo):

```
export FLASK_DEBUG=1
python3 app.py
```

Notas
- `start.sh` lanza la app en segundo plano y guarda el PID en `app.pid`.
- `stop.sh` busca `app.pid` y termina el proceso si está activo.
# ED