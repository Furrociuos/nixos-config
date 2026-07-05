import QtQuick
import QtQuick.Controls
import "../../Services"
import "../../Elements"

Row {
    id: root
    spacing: 10
    anchors.centerIn: parent

    required property color accentColor
    required property color inactiveAccentColor

    Icon {
        icon: Audio.outputIsMuted ? "volume_off" : Audio.volumePercent >= 50 ? "volume_up" : Audio.volumePercent >= 25 ? "volume_down" : "volume_mute"
        size: 48
        iconColor: root.accentColor
        anchors.verticalCenter: parent.verticalCenter
    }

    Icon {
        icon: Audio.inputIsMuted ? "mic_off" : "mic"
        size: 48
        iconColor: root.accentColor
        anchors.verticalCenter: parent.verticalCenter
        visible: Audio.inputIsMuted
    }

    Slider {
        id: slider
        value: Audio.volumePercent
        from: 0
        to: 100
        anchors.verticalCenter: parent.verticalCenter
        visible: !Audio.outputIsMuted

        background: Rectangle {
            color: root.inactiveAccentColor
            implicitWidth: 225
            implicitHeight: 10
            radius: 20

            Rectangle {
                color: root.accentColor
                width: slider.value * (parent.width / 100)
                height: 10
                radius: 20
            }
        }
        
        handle: Item {
            x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
            y: slider.topPadding + slider.availableHeight / 2 - height / 2
            implicitWidth: 1
            implicitHeight: 1
        }

        MouseArea {
            anchors.fill: parent
        }
    }

    Text {
        text: Audio.volumePercent + "%"
        font.pixelSize: 18
        font.weight: Font.Bold
        color: root.accentColor
        anchors.verticalCenter: parent.verticalCenter
        visible: !Audio.outputIsMuted
    }
}
