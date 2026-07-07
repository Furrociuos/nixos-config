import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io

Item {
    id: root

    required property TextField clipboardTextField
    required property ListView itemsList
    property list<var> items: []
    property list<var> foundItems: items

    Process {
        id: notificationsFetchProc
        command: ["cliphist", "list"]
        stdout: StdioCollector {
            onStreamFinished: {
                items = text.split('\n').filter(line => line.trim() !== "").map(line => {
                    const parts = line.split('\t');
                    return {
                        id: parseInt(parts[0], 10),
                        content: parts.length > 1 ? parts.slice(1).join('\t') : ""
                    };
                });
                updateFoundItems();
            }
        }
        running: true
    }

    Process {
        id: notificationsDecodeProc
    }

    function updateItems() {
        notificationsFetchProc.running = true;
    }

    function updateFoundItems() {
        foundItems = items.filter(i => i.content.toLowerCase().includes(clipboardTextField.text.toLowerCase()));
        itemsList.currentIndex = foundItems.length > 0 ? 0 : -1;
        itemsList.positionViewAtIndex(0, ListView.Beginning);
    }

    function copyEntry(id) {
        notificationsDecodeProc.command = ["sh", "-c", "cliphist decode " + id + " | wl-copy"];
        notificationsDecodeProc.running = true;
    }

    function clearClipboard() {
        notificationsDecodeProc.command = ["sh", "-c", "cliphist wipe"];
        notificationsDecodeProc.running = true;
    }
}
