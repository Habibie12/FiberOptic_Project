function confirmStart() {

    if (!confirm("Start Fiber Video Streaming System?")) {
        return false;
    }

    document.body.style.cursor = "wait";

    return true;
}


function confirmStop() {

    if (!confirm("Stop Fiber Video Streaming System?")) {
        return false;
    }

    document.body.style.cursor = "wait";

    return true;
}


document.addEventListener("DOMContentLoaded", () => {
    const frame = document.getElementById("webrtcFrame");

    if (!frame) {
        return;
    }

    frame.addEventListener("load", () => {
        frame.style.opacity = "1";
    });

    frame.addEventListener("error", () => {
        frame.style.opacity = "0.7";
    });
});