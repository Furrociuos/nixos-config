import QtQuick
import Quickshell.Io

Item {
    id: root

    readonly property bool isRunning: gamescopeProcess.running
    property string log: ""

    Process {
        id: gamescopeProcess
        running: false
        command: ["env", "STEAM_MULTIPLE_XWAYLANDS=1", "gamescope", "-f", "-w", 1920, "-h", 1080, "-r", "120", "-e", "--mangoapp", "--force-grab-cursor", "--backend", "wayland", "--xwayland-count", "2", "--force-composition", "--expose-wayland", "--", "env", "DISCORD_PIPES=1", "PROTON_DISCORD_BRIDGE=1", "DXVK_HUD=compiler", "SteamDeck=0", "steam", "-steamdeck", "-steamos3"]

        stdout: SplitParser {
            onRead: data => root.log += data + "\n"
        }

        stderr: SplitParser {
            onRead: data => root.log += data + "\n"
        }
    }

    function startGamescope() {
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
