import subprocess
import os


def system_running():

    result = subprocess.run(
        ["pgrep", "-f", "ffmpeg"],
        stdout=subprocess.PIPE
    )

    return result.returncode == 0
    

CAMERA_DEVICE = "/dev/video0"

def camera_connected():

    return os.path.exists(CAMERA_DEVICE)