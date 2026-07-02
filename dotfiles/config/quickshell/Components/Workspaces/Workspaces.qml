pragma ComponentBehavior: Bound
import QtQuick
import Quickshell.Hyprland
import Quickshell.Io

Column {
    id: root

    required property HyprlandMonitor hyprMonitor
    required property int pillRadius
    required property color primaryColor
    required property color primaryInactive
    required property color secondaryColor
    required property color secondaryInactive

    spacing: 6

    property bool containsMouse: {
        for (var i = 0; i < repeater.count; i++) {
            if (repeater.itemAt(i)?.isHovered)
                return true;
        }
        return false;
    }

    Repeater {
        id: repeater
        model: Hyprland.workspaces.values.filter(ws => ws.monitor === root.hyprMonitor && !ws.name.startsWith("special:"))

        WorkspaceButton {
            required property var modelData
            workspace: modelData
            primaryColor: root.primaryColor
            primaryInactive: root.primaryInactive
            secondaryColor: root.secondaryColor
            secondaryInactive: root.secondaryInactive
            pillRadius: root.pillRadius
        }
    }

}
