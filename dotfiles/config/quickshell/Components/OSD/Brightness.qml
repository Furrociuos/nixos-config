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
        icon: BrightnessService.brightnessPercent <= 100 ? "brightness_6" : BrightnessService.brightnessPercent <= 80 ? "brightness_5" : BrightnessService.brightnessPercent <= 60 ? "brightness_4" : BrightnessService.brightnessPercent <= 40 ? "brightness_3" : BrightnessService.brightnessPercent <= 20 ? "brightness_2" : "brightness_1"
        size: 48
        iconColor: root.accentColor
        anchors.verticalCenter: parent.verticalCenter
    }

    Slider {
        id: slider
        value: BrightnessService.brightnessPercent
        from: 0
        to: 100
        anchors.verticalCenter: parent.verticalCenter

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
        text: BrightnessService.brightnessPercent + "%"
        font.pixelSize: 18
        font.weight: Font.Bold
        color: root.accentColor
        anchors.verticalCenter: parent.verticalCenter
    }
}
