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
        left: true
        top: true
        bottom: true
    }

    implicitWidth: {
        const monitor = Hyprland.monitorFor(modelData);
        return monitor && monitor.activeWorkspace && monitor.activeWorkspace?.hasFullscreen ? 0 : 100;
    }
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "shell:frame-left"
    WlrLayershell.exclusiveZone: frameItems.width

    Rectangle {
        id: frameItems
        width: root.frameThickness
        color: root.backgroundColor
        anchors {
            top: parent.top
            left: parent.left
            bottom: parent.bottom
        }
    }
}
