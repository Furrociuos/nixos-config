import QtQuick
import "../../Elements"


Rectangle {
    id: root

    required property color buttonColor
    required property color focusedColor
    required property color fontColor
    required property string icon
    required property string buttonText
    required property string buttonMap
    required property bool isFocused

    color: focus ? focusedColor : buttonColor
    width: 135
    height: 135
    radius: 20
    focus: root.isFocused

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12
        Icon {
            icon: root.icon
            iconColor: root.color == root.focusedColor ? root.fontColor : "white"
            anchors.horizontalCenter: parent.horizontalCenter
            size: 48
        }
        Text {
            text: root.buttonText
            color: root.color == root.focusedColor ? root.fontColor : "white"
            font.pixelSize: 16
            font.weight: Font.Bold
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: root.buttonMap
            color: root.color == root.focusedColor ? root.fontColor : "white"
            font.pixelSize: 12
            font.weight: Font.Bold
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}
