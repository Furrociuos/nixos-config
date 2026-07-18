import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

PanelWindow {
    id: root
    exclusiveZone: 0

    required property color backgroundColor
    required property color containerColor
    required property color accentColor
    required property color fontColor

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    Commands {
        id: commands
    }

    visible: false
    color: "transparent"

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: root.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    IpcHandler {
        target: "powermenu"
        function toggle(): void {
            root.visible = !root.visible;
            mainRow.index = -1;
        }
    }

    Rectangle {
        id: mainContainer
        color: root.backgroundColor
        border.color: root.accentColor
        anchors.centerIn: parent

        implicitWidth: mainRow.width + 40
        implicitHeight: 200

        radius: 20

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Row {
            id: mainRow
            anchors.centerIn: parent
            spacing: 20
            focus: root.visible

            property int index

            Keys.onPressed: event => {
                if (event.key === Qt.Key_P) {
                    mainRow.index = 0;
                    event.accepted = true;
                } else if (event.key === Qt.Key_R) {
                    mainRow.index = 1;
                    event.accepted = true;
                } else if (event.key === Qt.Key_S) {
                    mainRow.index = 2;
                    event.accepted = true;
                } else if (event.key === Qt.Key_L) {
                    mainRow.index = 3;
                    event.accepted = true;
                } else if (event.key === Qt.Key_X) {
                    mainRow.index = 4;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
                    root.visible = false;
                    event.accepted = true;
                }
            }

            Button {
                id: shutdownButton
                icon: "power_settings_new"
                buttonMap: "P"
                buttonText: "Shutdown"
                buttonColor: root.containerColor
                focusedColor: root.accentColor
                fontColor: root.fontColor
                focus: mainRow.index === 0

                Rectangle {
                    anchors.fill: parent
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    visible: shutdownMouseArea.containsMouse
                }

                MouseArea {
                    id: shutdownMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        if (mainRow.index === 0) {
                            root.visible = false;
                            commands.shutdown();
                        } else {
                            mainRow.index = 0;
                        }
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_P) {
                        event.accepted = mainRow.index === 0;
                        root.visible = false;
                        commands.shutdown();
                    }
                }
            }

            Button {
                id: rebootButton
                icon: "restart_alt"
                buttonMap: "R"
                buttonText: "Reboot"
                buttonColor: root.containerColor
                focusedColor: root.accentColor
                fontColor: root.fontColor
                focus: mainRow.index === 1

                Rectangle {
                    anchors.fill: parent
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    visible: rebootMouseArea.containsMouse
                }

                MouseArea {
                    id: rebootMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        if (mainRow.index === 1) {
                            root.visible = false;
                            commands.reboot();
                        } else {
                            mainRow.index = 1;
                        }
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_R) {
                        event.accepted = mainRow.index === 1;
                        root.visible = false;
                        commands.reboot();
                    }
                }
            }

            Button {
                id: suspendButton
                icon: "bedtime"
                buttonMap: "S"
                buttonText: "Suspend"
                buttonColor: root.containerColor
                focusedColor: root.accentColor
                fontColor: root.fontColor
                focus: mainRow.index === 2

                Rectangle {
                    anchors.fill: parent
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    visible: suspendMouseArea.containsMouse
                }

                MouseArea {
                    id: suspendMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        if (mainRow.index === 2) {
                            root.visible = false;
                            commands.suspend();
                        } else {
                            mainRow.index = 2;
                        }
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_S) {
                        event.accepted = mainRow.index === 2;
                        root.visible = false;
                        commands.suspend();
                    }
                }
            }

            Button {
                id: lockButton
                icon: "lock"
                buttonMap: "L"
                buttonText: "Lock"
                buttonColor: root.containerColor
                focusedColor: root.accentColor
                fontColor: root.fontColor
                focus: mainRow.index === 3

                Rectangle {
                    anchors.fill: parent
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    visible: lockMouseArea.containsMouse
                }

                MouseArea {
                    id: lockMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        if (mainRow.index === 3) {
                            root.visible = false;
                            commands.lock();
                        } else {
                            mainRow.index = 3;
                        }
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_L) {
                        event.accepted = mainRow.index === 3;
                        root.visible = false;
                        commands.lock();
                    }
                }
            }

            Button {
                id: logoutButton
                icon: "logout"
                buttonMap: "X"
                buttonText: "Logout"
                buttonColor: root.containerColor
                focusedColor: root.accentColor
                fontColor: root.fontColor
                focus: mainRow.index === 4

                Rectangle {
                    anchors.fill: parent
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    visible: logoutMouseArea.containsMouse
                }

                MouseArea {
                    id: logoutMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        if (mainRow.index === 4) {
                            root.visible = false;
                            commands.logout();
                        } else {
                            mainRow.index = 4;
                        }
                    }
                }

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_X) {
                        event.accepted = mainRow.index === 4;
                        root.visible = false;
                        commands.logout();
                    }
                }
            }
        }
    }
}
