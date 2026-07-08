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