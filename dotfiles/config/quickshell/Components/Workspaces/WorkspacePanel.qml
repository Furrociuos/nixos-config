pragma ComponentBehavior: Bound
import QtQuick
import Quickshell.Hyprland
import Quickshell.Io

Item {
    id: root
    required property var modelData
    property HyprlandMonitor hyprMonitor: Hyprland.monitorFor(modelData)

    required property color surface
    required property color primaryColor
    required property color primaryInactive
    required property color secondaryColor
    required property color secondaryInactive
    required property int panelWidth

    implicitHeight: workspacePanel.height
    implicitWidth: workspacePanel.width

    anchors.centerIn: parent

    Timer {
        id: hideTimer
        interval: 1000
        onTriggered: workspacePanel.isVisible = false
    }

    Connections {
        target: root.hyprMonitor
        function onActiveWorkspaceChanged() {
            workspacePanel.isVisible = true;
            hideTimer.restart();
        }
    }

    Connections {
        target: workspaceIndicator
        function onContainsMouseChanged() {
            if (workspaceIndicator.containsMouse) {
                workspacePanel.isVisible = true;
                hideTimer.restart();
            }
        }
    }

    Rectangle {
        id: workspacePanel
        property bool isVisible: mouseArea.containsMouse ? true : false
        color: root.surface
        width: (isVisible) ? root.panelWidth : 5
        height: workspaceIndicator.implicitHeight + 25
        opacity: height > 5 ? 1 : 0

        anchors {
            left: parent.left
            verticalCenter: parent.verticalCenter
        }

        topRightRadius: 20
        bottomRightRadius: 20

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 50
                easing.type: Easing.InOutCubic
            }
        }

        Behavior on width {
            NumberAnimation {
                duration: 50
                easing.type: Easing.InOutCubic
            }
        }

        Workspaces {
            id: workspaceIndicator
            property bool isVisible: false
            visible: !workspaceIndicator.isVisible
            anchors.centerIn: workspacePanel
            anchors.horizontalCenterOffset: workspacePanel.isVisible ? 2 : -8
            hyprMonitor: root.hyprMonitor
            primaryColor: root.primaryColor
            primaryInactive: root.primaryInactive
            secondaryColor: root.secondaryColor
            secondaryInactive: root.secondaryInactive
            pillRadius: workspacePanel.width > 5 ? 20 : 0

            Behavior on anchors.horizontalCenterOffset {
                NumberAnimation {
                    duration: 50
                    easing.type: Easing.InOutCubic
                }
            }
        }
    }
}
