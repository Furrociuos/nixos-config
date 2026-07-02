import QtQuick
import Quickshell.Io
import "../../../Elements"

ModuleBackground {
    id: root
    required property string font
    required property color fontColor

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
    }
}
