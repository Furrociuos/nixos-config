pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick

Variants {
    id: root
    model: Quickshell.screens
    required property string backgroundColor
    required property int cornerSize

    Scope {
        id: scope
        property var modelData

        // Top-left
        PanelWindow {
            screen: scope.modelData
            color: "transparent"
            WlrLayershell.layer: WlrLayer.Top
            implicitWidth: root.cornerSize
            implicitHeight: root.cornerSize
            anchors {
                top: true
                left: true
            }
            Canvas {
                anchors.fill: parent
                opacity: !Hyprland.focusedWorkspace?.hasFullscreen ? 1 : 0
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.fillStyle = root.backgroundColor;
                    ctx.beginPath();
                    ctx.moveTo(0, 0);
                    ctx.lineTo(width, 0);
                    ctx.arcTo(0, 0, 0, height, width);
                    ctx.lineTo(0, height);
                    ctx.closePath();
                    ctx.fill();
                }
            }
        }

        // Top-right
        PanelWindow {
            screen: scope.modelData
            color: "transparent"
            WlrLayershell.layer: WlrLayer.Top
            implicitWidth: root.cornerSize
            implicitHeight: root.cornerSize
            anchors {
                top: true
                right: true
            }
            Canvas {
                anchors.fill: parent
                opacity: !Hyprland.focusedWorkspace?.hasFullscreen ? 1 : 0
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.fillStyle = root.backgroundColor;
                    ctx.beginPath();
                    ctx.moveTo(width, 0);
                    ctx.lineTo(0, 0);
                    ctx.arcTo(width, 0, width, height, width);
                    ctx.lineTo(width, height);
                    ctx.closePath();
                    ctx.fill();
                }
            }
        }

        // Bottom-left
        PanelWindow {
            screen: scope.modelData
            color: "transparent"
            WlrLayershell.layer: WlrLayer.Top
            implicitWidth: root.cornerSize
            implicitHeight: root.cornerSize
            anchors {
                bottom: true
                left: true
            }
            Canvas {
                anchors.fill: parent
                opacity: !Hyprland.focusedWorkspace?.hasFullscreen ? 1 : 0
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.fillStyle = root.backgroundColor;
                    ctx.beginPath();
                    ctx.moveTo(0, height);
                    ctx.lineTo(width, height);
                    ctx.arcTo(0, height, 0, 0, width);
                    ctx.lineTo(0, 0);
                    ctx.closePath();
                    ctx.fill();
                }
            }
        }

        // Bottom-right
        PanelWindow {
            screen: scope.modelData
            color: "transparent"
            WlrLayershell.layer: WlrLayer.Top
            implicitWidth: root.cornerSize
            implicitHeight: root.cornerSize
            anchors {
                bottom: true
                right: true
            }
            Canvas {
                anchors.fill: parent
                opacity: !Hyprland.focusedWorkspace?.hasFullscreen ? 1 : 0
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.fillStyle = root.backgroundColor;
                    ctx.beginPath();
                    ctx.moveTo(width, height);
                    ctx.lineTo(0, height);
                    ctx.arcTo(width, height, width, 0, width);
                    ctx.lineTo(width, 0);
                    ctx.closePath();
                    ctx.fill();
                }
            }
        }
    }
}
