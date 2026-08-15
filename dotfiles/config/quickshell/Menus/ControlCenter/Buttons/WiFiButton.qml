import QtQuick
import QtQuick.Layouts
import "../../../Services"
import "../../../Elements"
import ".."

Rectangle {
    id: root

    required property color containerColor
    required property color accentColor
    required property color outline
    required property color inactiveAccentColor
    required property color fontColor
    required property int buttonWidth

    property bool isEnabled: Network.isWired ? true : Network.enabled ? true : false
    signal closePanel

    width: root.buttonWidth
    height: 50
    color: root.containerColor
    border.color: root.outline
    border.width: 0.5
    radius: 20

    KittyPanel {
        id: tui
    }

    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        color: "transparent"
        border.color: root.accentColor
        border.width: 2
        visible: parent.activeFocus || buttonMouseArea.containsMouse
    }

    MouseArea {
        id: buttonMouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            tui.openPanel("wlctl");
            root.closePanel();
        }
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_T) {
            Network.toggle();
            event.accepted = true;
        } else if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
            tui.openPanel("wlctl");
            root.closePanel();
            event.accepted = true;
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Rectangle {
            id: icon
            implicitWidth: 32
            implicitHeight: 32
            radius: 20
            color: !root.isEnabled ? root.inactiveAccentColor : root.accentColor

            Icon {
                icon: Network.isWired ? "cable" : Network.signalIcon
                size: 18
                iconColor: root.fontColor
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                onClicked: Network.toggle()
            }
        }

        Column {
            spacing: 2
            anchors.left: icon.right
            anchors.leftMargin: 10

            Text {
                text: "Network"
                font.pixelSize: 14
                font.weight: Font.Bold
                color: "white"
            }

            Text {
                text: Network.isWired ? "Wired" : Network.networkName == "" ? "Disconnected" : root.isEnabled ? Network.networkName : "Disabled"
                font.pixelSize: 11
                color: "white"
                Layout.maximumWidth: parent.width - 50
                elide: Text.ElideRight
                clip: true
            }

        }
    }
}
