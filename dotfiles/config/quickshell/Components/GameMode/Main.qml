import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    exclusiveZone: 0

    required property color backgroundColor
    required property color containerColor
    required property color accentColor
    required property color inactiveAccentColor
    required property color fontColor
    required property color errorColor

    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    visible: false
    color: "transparent"

    GamescopeProcess {
        id: gamescope
    }

    IpcHandler {
        target: "gamemode"
        function toggle() {
            root.visible = !root.visible;
        }
        function startGamescope() {
            gamescope.startGamescope();
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "shell:gamepanel"
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    Rectangle {
        id: mainContainer
        color: root.backgroundColor
        border.color: root.accentColor

        height: mainColumn.height + 40
        width: 500

        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            bottomMargin: 10
        }
        radius: 20

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Column {
            id: mainColumn

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width - 40
            spacing: 10

            property int currentIndex: 0
            property int totalItems: mainColumn.children.length - 1

            Keys.onPressed: event => {
                if (event.key === Qt.Key_Up || event.key === Qt.Key_K) {
                    currentIndex = (currentIndex - 1 + totalItems) % totalItems;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Down || event.key === Qt.Key_J) {
                    currentIndex = (currentIndex + 1 + totalItems) % totalItems;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
                    root.visible = false;
                    event.accepted = true;
                }
            }

            GameModeButton {
                id: gameButton
                containerColor: root.containerColor
                accentColor: root.accentColor
                inactiveAccentColor: root.inactiveAccentColor
                fontColor: root.fontColor
                buttonWidth: mainColumn.width
                onClosePanel: root.visible = false
                focus: mainColumn.currentIndex == 0 ? true : false
                gamescopeProcess: gamescope
            }

            UpdateButton {
                id: updateButton
                containerColor: root.containerColor
                accentColor: root.accentColor
                inactiveAccentColor: root.inactiveAccentColor
                fontColor: root.fontColor
                buttonWidth: mainColumn.width
                focus: mainColumn.currentIndex == 1 ? true : false
            }

            Rectangle {
                id: logContainer
                width: mainColumn.width
                height: 200
                color: root.containerColor
                radius: 20
                visible: gamescope.isRunning

                ScrollView {
                    id: log
                    anchors.fill: parent
                    anchors.margins: 12
                    clip: true

                    Text {
                        width: parent.width
                        text: gamescope.log
                        color: "white"
                        font.family: "monospace"
                        font.pixelSize: 11
                        wrapMode: Text.WrapAnywhere
                        onTextChanged: log.ScrollBar.vertical.position = 1.0 - log.ScrollBar.vertical.size
                    }
                }
            }
        }
    }
}
