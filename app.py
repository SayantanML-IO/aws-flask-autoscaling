import socket
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return f"Hostname:{socket.gethostname()}\n"

@app.route("/health")
def healthy():
    return "ok\n", 200

if __name__ == "__main__":
    app.run(host = "0.0.0.0", port = 5000)