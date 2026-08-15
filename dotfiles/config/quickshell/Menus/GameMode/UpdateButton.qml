import QtQuick
import Quickshell.Io
import "../../Elements"

Rectangle {
    id: root

    required property color containerColor
    required property color accentColor
    required property color outline
    required property color inactiveAccentColor
    required property color fontColor
    required property int buttonWidth

    signal closePanel

    width: root.buttonWidth
    height: 50
    color: root.containerColor
    border.color: root.outline
    border.width: 0.5
    radius: 20

    Process {
        id: updateProcess
        command: ["steam-rom-manager", "add", "--all"]
        running: false
    }

    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        color: "transparent"
        border.color: root.accentColor
        border.width: 2
        visible: parent.activeFocus
    }

    MouseArea {
        id: buttonMouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            updateProcess.running = true;
        }
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
            updateProcess.running = true;
            event.accepted = true;
        }
    }

    Row {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Rectangle {
            implicitWidth: 32
            implicitHeight: 32
            radius: 20
            color: !updateProcess.running ? root.inactiveAccentColor : root.accentColor

            Icon {
                icon: "update"
                size: 18
                iconColor: root.fontColor
                anchors.centerIn: parent
            }
        }

        Text {
            text: updateProcess.running ? "Updating..." : "Update Library"
            font.pixelSize: 16
            font.weight: Font.Bold
            anchors.verticalCenter: parent.verticalCenter
            color: "white"
            elide: Text.ElideRight
            clip: true
        }
    }
}
