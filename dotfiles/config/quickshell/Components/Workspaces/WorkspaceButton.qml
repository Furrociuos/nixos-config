import QtQuick
import Quickshell.Hyprland
import Quickshell.Wayland

Item {
    id: root

    required property HyprlandWorkspace workspace
    required property int pillRadius
    required property color primaryColor
    required property color primaryInactive
    required property color secondaryColor
    required property color secondaryInactive

    implicitHeight: (root.isActive || root.isHovered) ? 64 : 32
    implicitWidth: 12

    property bool isActive: workspace.active
    property bool isHovered: mouseArea.containsMouse
    property bool isNamed: isNaN(workspace.name)

    Behavior on implicitHeight {
        NumberAnimation {
            duration: 75
            easing.type: Easing.InOutCubic
        }
    }

    Rectangle {
        width: 12
        height: root.implicitHeight
        radius: root.pillRadius
        color: root.isActive && root.isNamed ? root.secondaryColor : !root.isActive && root.isNamed ? root.secondaryInactive : root.isActive ? root.primaryColor : !root.isActive ? root.primaryInactive : ""

        Behavior on radius {
            NumberAnimation {
                duration: 50
                easing.type: Easing.InOutCubic
            }
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked: root.workspace.activate()
            cursorShape: Qt.PointingHandCursor
        }
    }
}
