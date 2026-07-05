import QtQuick
import Quickshell.Io
import Quickshell.Hyprland

Item {
    id: root

    Process {
        id: shutdown
        command: ["systemctl", "poweroff"]
        running: false
    }

    Process {
        id: reboot
        command: ["systemctl", "reboot"]
        running: false
    }

    Process {
        id: suspend
        command: ["systemctl", "suspend"]
        running: false
    }

    Process {
        id: lock
        command: ["loginctl", "lock-session"]
        running: false
    }

    function shutdown() {
        shutdown.running = true
    }

    function reboot() {
        reboot.running = true
    }

    function suspend() {
        suspend.running = true
    }

    function lock() {
        lock.running = true
    }

    function logout() {
        Hyprland.dispatch("hl.dsp.exit()")
    }
}
