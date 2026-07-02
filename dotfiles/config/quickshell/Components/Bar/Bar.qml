pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../../Services"
import "Modules"

Variants {
    id: root
    model: Quickshell.screens

    required property color barBackground
    required property color fontColor
    required property color moduleBackground
    required property color primaryColor
    required property color onPrimary
    required property color primaryContainer
    required property color onPrimaryContainer
    required property color secondaryColor
    required property color onSecondaryColor
    required property string font
    required property int barHeight

    PanelWindow {
        id: barWindow
        property var modelData
        screen: modelData

        anchors {
            top: true
            left: true
            right: true
        }

        IdleInhibitor {
            window: barWindow
            enabled: IdleService.idleInhibitorEnabled
        }

        implicitHeight: {
            const monitor = Hyprland.monitorFor(modelData);
            return monitor && monitor.activeWorkspace && monitor.activeWorkspace.hasFullscreen ? 0 : root.barHeight;
        }
        color: root.barBackground

        WlrLayershell.layer: WlrLayer.Top
        WlrLayershell.namespace: "shell:bar"

        Row {
            id: barLeftItems
            anchors.left: parent.left
            anchors.leftMargin: 20
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            FocusedWindow {
                backgroundColor: root.moduleBackground
                font: root.font
                fontColor: root.fontColor
            }
        }

        Row {
            anchors.centerIn: parent
            spacing: 2

            NotificationCenter {
                backgroundColor: root.moduleBackground
                font: root.font
                fontColor: root.fontColor
            }
        }

        Row {
            anchors.right: parent.right
            anchors.rightMargin: 20
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            SysTray {
                backgroundColor: root.moduleBackground
                parentWindow: barWindow
            }
            Battery {
                backgroundColor: root.moduleBackground
                font: root.font
                fontColor: root.onPrimary
                accentColor: root.primaryColor
            }
            ControlCenter {
                backgroundColor: root.moduleBackground
                font: root.font
                fontColor: root.onPrimary
                accentColor: root.primaryColor
            }
        }
    }
}
