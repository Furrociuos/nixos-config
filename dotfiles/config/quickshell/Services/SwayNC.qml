pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int count: 0
    property bool dnd: false
    property bool inhibited: false

    Process {
        id: swayncProc
        command: ["swaync-client", "-s"]  // e.g. swaync-client -swb
        running: true
        onRunningChanged: if (!running)
            running = true

        stdout: SplitParser {
            onRead: line => {
                if (!line.trim())
                    return;
                const data = JSON.parse(line);
                console.log("count:", data.count, "dnd:", data.dnd);
                root.count = data.count;
                root.dnd = data.dnd;
                root.inhibited = data.inhibited;
            }
        }
    }

    Process {
        id: swaync
    }

    function togglePanel() {
        swaync.command = ["swaync-client", "-t"];
        swaync.running = true;
    }

    function toggleDND() {
        swaync.command = ["swaync-client", "-d"];
        swaync.running = true;
    }
}
