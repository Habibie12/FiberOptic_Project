from pathlib import Path
import subprocess

# Project root
PROJECT_DIR = Path(__file__).resolve().parent

# Script paths
START_SCRIPT = PROJECT_DIR / "scripts" / "start_system.sh"
STOP_SCRIPT = PROJECT_DIR / "scripts" / "stop_system.sh"


def start_system():
    subprocess.Popen(["bash", str(START_SCRIPT)])


def stop_system():
    subprocess.Popen(["bash", str(STOP_SCRIPT)])