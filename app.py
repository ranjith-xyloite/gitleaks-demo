from flask import Flask

app = Flask(__name__)

aws_access_key_id = "AKIAABCDEFGHIJKLMNOP"

@app.route("/")
def home():
    return "Prepare for trouble! And make it double! The DevSecOps pipeline is live."

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080, debug=False)