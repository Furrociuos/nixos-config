pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property int brightnessPercent: 0

    function increaseBrightness(percent: int) {
        setter.command = ["brightnessctl", "set", "+" + percent + "%"];
        setter.running = true;
    }

    function decreaseBrightness(percent: int) {
        setter.command = ["brightnessctl", "set", percent + "%-"];
        setter.running = true;
    }

    function setBrightness(percent: int) {
        setter.command = ["brightnessctl", "set", percent + "%"];
        setter.running = true;
    }

    function refresh() {
        getter.running = true;
    }

    Process {
        id: getter
        command: ["bash", "-c", "brightnessctl info | grep -oP '\\(\\K[0-9]+'"]
        running: true

        stdout: SplitParser {
            onRead: line => {
                const val = parseInt(line.trim());
                if (!isNaN(val))
                    root.brightnessPercent = val;
            }
        }
    }

    FileView {
        id: brightnessFile
        path: "/sys/class/backlight/intel_backlight/brightness"  // adjust to your backlight name
        watchChanges: true
        onFileChanged: root.refresh()
    }

    Process {
        id: setter
        running: false
        onRunningChanged: if (!running)
            root.refresh()
    }
}
