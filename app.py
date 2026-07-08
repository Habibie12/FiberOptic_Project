from flask import Flask, render_template, redirect
import time

from control import start_system, stop_system
from status import system_running, camera_connected

app = Flask(__name__)


@app.route("/")
def home():

    status = "🟢 Running" if system_running() else "🔴 Stopped"

    if camera_connected():

        camera_status = "🟢 Connected"
        camera_class = "running"

    else:

        camera_status = "🔴 Disconnected"
        camera_class = "stopped"

    return render_template(

        "index.html",

        status=status,

        camera_status=camera_status,

        camera_class=camera_class

    )


@app.route("/start")
def start():

    start_system()

    # Wait until the stream is actually running
    timeout = 5
    start_time = time.time()

    while time.time() - start_time < timeout:

        if system_running():
            break

        time.sleep(0.2)

    return redirect("/")


@app.route("/stop")
def stop():

    stop_system()

    # Wait until the stream has completely stopped
    timeout = 5
    start_time = time.time()

    while time.time() - start_time < timeout:

        if not system_running():
            break

        time.sleep(0.2)

    return redirect("/")


if __name__ == "__main__":

    app.run(
        host="0.0.0.0",
        port=5000
    )
