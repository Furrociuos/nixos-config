import QtQuick
import Quickshell.Io

Item {
    id: root

    property bool isRunning: gamescopeProcess.running
    property string log: ""

    Process {
        id: gamescopeProcess
        running: false
        command: ["bash", "-c", "env gamescope -f -w 1920 -h 1080 -r 120 -e --force-grab-cursor --allow-deferred-backend --mangoapp --xwayland-count 2 -- steam -gamepadui -steamdeck -steamos3"]

        stdout: SplitParser {
            onRead: data => root.log += data + "\n"
        }

        stderr: SplitParser {
            onRead: data => root.log += data + "\n"
        }
    }

    function startGamescope() {
      gamescopeProcess.running = true
    }

    Timer {
        id: steamExitPoller
        interval: 300
        repeat: true
        onTriggered: checkSteamRunning.running = true
    }

    Process {
        id: checkSteamRunning
        running: false
        command: ["pgrep", "gamescope"]
        // pgrep exits 0 if a matching process is found, 1 if none found
        onExited: exitCode => {
            if (exitCode !== 0) {
                steamExitPoller.stop()
                root.isRunning = false
            }
        }
    }


    Process {
        id: steamShutdown
        command: ["steam", "-shutdown"]
        running: false
    }

    function shutdownSteam() {
        if (gamescopeProcess.isRunning) {
            steamShutdown.running = true;
        }
    }
}
