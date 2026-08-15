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

    property bool isEnabled: Bluetooth.enabled ? true : false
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
        visible: root.activeFocus || buttonMouseArea.containsMouse
    }

    MouseArea {
        id: buttonMouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            tui.openPanel("bluetui");
            root.closePanel();
        }
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_T) {
            Bluetooth.toggle();
            event.accepted = true;
        } else if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
            tui.openPanel("bluetui");
            root.closePanel();
            event.accepted = true;
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Rectangle {
            implicitWidth: 32
            implicitHeight: 32
            radius: 20
            color: !root.isEnabled ? root.inactiveAccentColor : root.accentColor

            Icon {
                icon: Bluetooth.isConnected ? "bluetooth_connected" : Bluetooth.enabled ? "bluetooth" : "bluetooth_disabled"
                size: 18
                iconColor: root.fontColor
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                onClicked: Bluetooth.toggle()
            }
        }

        Text {
            text: Bluetooth.isConnected ? "Connected" : root.isEnabled ? "Bluetooth" : "Disabled"
            font.pixelSize: 16
            font.weight: Font.Bold
            color: "white"
            Layout.maximumWidth: parent.width - 40
            elide: Text.ElideRight
            clip: true
        }
    }
}
