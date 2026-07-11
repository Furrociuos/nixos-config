import QtQuick
import Quickshell.Io
import "../../../Elements"
import "../../../Services"

ModuleBackground {
    id: root
    required property string font
    required property color fontColor

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mouse => {
            if (mouse.button === Qt.RightButton) {
                SwayNC.toggleDND();
            } else {
                SwayNC.togglePanel();
            }
        }
        cursorShape: Qt.PointingHandCursor
    }

    Row {
        id: row
        anchors.centerIn: parent
        height: 28

        spacing: 10

        Text {
            id: clock
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 16
            font.family: root.font
            color: root.fontColor

            Process {
                id: clockProcess
                command: ["date", "+%I:%M %p"]
                running: true
                stdout: StdioCollector {
                    onStreamFinished: clock.text = this.text
                }
            }

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clockProcess.running = true
            }
        }

        Text {
            id: separator
            anchors.verticalCenter: parent.verticalCenter
            text: "•"
            font.pixelSize: 16
            font.family: root.font
            color: root.fontColor
        }

        Text {
            id: date
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 16
            font.family: root.font
            color: root.fontColor

            Process {
                id: dateProcess
                command: ["date", "+%A, %B %d"]
                running: true
                stdout: StdioCollector {
                    onStreamFinished: date.text = this.text
                }
            }

            Timer {
                interval: 60000
                running: true
                repeat: true
                onTriggered: dateProcess.running = true
            }
        }

        Text {
            id: separator2
            anchors.verticalCenter: parent.verticalCenter
            text: "•"
            font.pixelSize: 16
            font.family: root.font
            color: root.fontColor
            visible: notifications.count > 0 || notifications.dnd || notifications.inhibited
        }

        Row {
            id: notifications
            spacing: 5
            anchors.verticalCenter: parent.verticalCenter
            visible: notifications.count > 0 || notifications.dnd || notifications.inhibited

            property int count: SwayNC.count
            property bool dnd: SwayNC.dnd
            property bool inhibited: SwayNC.inhibited

            Icon {
                icon: notifications.dnd ? "do_not_disturb_on" : notifications.inhibited ? "notifications_paused" : notifications.count > 0 ? "notifications_unread" : ""
                iconColor: "white"
                size: 22
            }

            Text {
                text: notifications.count.toString()
                color: "white"
                font.pixelSize: 16
                font.weight: Font.Bold
                anchors.verticalCenter: parent.verticalCenter
                visible: {
                    if (notifications.dnd)
                        return false;
                    else if (notifications.inhibited && notifications.count > 0)
                        return true;
                    else if (notifications.count > 0)
                        return true;
                    else
                        return false;
                }
            }
        }
    }
}
