import QtQuick
import Quickshell.Io

Item {
    id: root

    readonly property bool isRunning: gamescopeProcess.running
    property string log: ""

    Process {
        id: gamescopeProcess
        running: false

        stdout: SplitParser {
            onRead: data => root.log += data + "\n"
        }

        stderr: SplitParser {
            onRead: data => root.log += data + "\n"
        }
    }

    function startGamescope(width: string, height: string) {
        gamescopeProcess.command = ["env", "STEAM_MULTIPLE_XWAYLANDS=1", "gamescope", "-f", "-w", width, "-h", height, "-r", "120", "-e", "--mangoapp", "--force-grab-cursor", "--backend", "wayland", "--xwayland-count", "2", "--", "env", "SteamDeck=0", "steam", "-steamdeck", "-steamos3"];
        gamescopeProcess.running = true;
    }

    Process {
        id: steamShutdown
        command: ["steam", "-shutdown"]
        running: false
    }

    function shutdownSteam() {
        if (gamescopeProcess.running) {
            steamShutdown.running = true;
        }
    }
}
