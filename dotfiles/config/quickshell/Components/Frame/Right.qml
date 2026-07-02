pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

PanelWindow {
    id: root
    screen: modelData

    required property int frameThickness
    required property color backgroundColor
    property alias frameItem: frameItems

    mask: Region {
        item: frameItems
    }

    anchors {
        right: true
        top: true
        bottom: true
    }

    implicitWidth: {
        const monitor = Hyprland.monitorFor(modelData);
        return monitor && monitor.activeWorkspace && monitor.activeWorkspace?.hasFullscreen ? 0 : 100;
    }
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "shell:frame-right"
    WlrLayershell.exclusiveZone: frame.width

    Rectangle {
        id: frame
        width: root.frameThickness
        color: root.backgroundColor
        anchors {
            top: parent.top
            right: parent.right
            bottom: parent.bottom
        }

        Column {
            id: frameItems
            anchors.fill: parent
            width: 50
        }
    }
}
