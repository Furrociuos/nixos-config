import QtQuick
import Quickshell.Io

Item {
    Process {
        id: tuiPanel
        running: false
    }

    function openPanel(cmd: string) {
        tuiPanel.command = ["kitty", "+kitten", "panel", "--edge=center", "--layer=overlay", "--focus-policy=exclusive", "--margin-top=200", "--margin-bottom=200", "--margin-left=400", "--margin-right=400", "sh", "-c", cmd];
        tuiPanel.running = true;
    }
}
