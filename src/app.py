from flask import Flask, jsonify
import socket
import datetime

app = Flask(__name__)

@app.route('/api/v1/details')
def details():
    return jsonify({
        'message': 'Hello World'
    })

@app.route('/api/v1/health')
def health():
    return jsonify({
        'status': 'up',
        'hostname': socket.gethostname(),
        'time' : datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }),200

if __name__ == '__main__':
    app.run(host='0.0.0.0')
