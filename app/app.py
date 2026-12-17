import os
import socket
from flask import Flask, jsonify

app = Flask(__name__)
VERSION = os.getenv("APP_VERSION", "dev")
GREETING = os.getenv("GREETING", "hello v1.1")


@app.get("/")
def index():
    return jsonify(message=GREETING, version=VERSION, host=socket.gethostname())


@app.get("/health")
def health():
    return jsonify(status="ok"), 200