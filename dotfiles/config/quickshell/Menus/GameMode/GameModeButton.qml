import QtQuick
import QtQuick.Layouts
import "../../Elements"

Rectangle {
    id: root

    required property color containerColor
    required property color accentColor
    required property color outline
    required property color inactiveAccentColor
    required property color fontColor
    required property int buttonWidth
    required property GamescopeProcess gamescopeProcess

    signal closePanel

    width: root.buttonWidth
    height: 50
    color: root.containerColor
    border.color: root.outline
    border.width: 0.5
    radius: 20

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
            if (root.gamescopeProcess.isRunning) {
                root.gamescopeProcess.shutdownSteam();
            } else {
                root.gamescopeProcess.startGamescope();
            }
            root.closePanel();
        }
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
            if (root.gamescopeProcess.isRunning) {
                root.gamescopeProcess.shutdownSteam();
            } else {
                root.gamescopeProcess.startGamescope();
            }
            root.closePanel();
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
            color: !root.gamescopeProcess.isRunning ? root.inactiveAccentColor : root.accentColor

            Icon {
                icon: "stadia_controller"
                size: 18
                iconColor: root.fontColor
                anchors.centerIn: parent
            }
        }

        Text {
            text: root.gamescopeProcess.isRunning ? "Stop Gamescope" : "Start Gamescope"
            font.pixelSize: 16
            font.weight: Font.Bold
            anchors.verticalCenter: parent.verticalCenter
            color: "white"
            elide: Text.ElideRight
            clip: true
        }
    }
}
