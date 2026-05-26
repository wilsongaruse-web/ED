from flask import Flask, render_template
from auth import auth_bp
from models import init_db
import os

app = Flask(__name__)
# Usar variable de entorno para la clave secreta; mantener fallback razonable
app.secret_key = os.getenv("SECRET_KEY", "clave_secreta_segura")

# Registrar blueprint de autenticación
app.register_blueprint(auth_bp)

@app.route("/")
def inicio():
    return render_template('principal.html', titulo='Productos Alimenticios ED')

if __name__ == "__main__":
    init_db()
    # Leer configuración desde variables de entorno
    host = os.getenv("FLASK_HOST", "0.0.0.0")
    port = int(os.getenv("FLASK_PORT", "5000"))
    debug = os.getenv("FLASK_DEBUG", "False").lower() in ("1", "true", "yes")
    app.run(host=host, port=port, debug=debug)
