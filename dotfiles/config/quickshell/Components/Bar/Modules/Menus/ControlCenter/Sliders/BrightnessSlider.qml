import QtQuick
import QtQuick.Controls
import "../../../../../../Services"
import "../../../../../../Elements"
import ".."

Rectangle {
    id: root

    required property color accentColor
    required property color inactiveAccentColor
    required property int sliderWidth

    signal closePanel
    signal focusChanged

    color: "transparent"
    width: row.width
    height: row.height

    KittyPanel {
        id: tui
    }

    Keys.onPressed: event => {
        if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
            slider.focus = true;
            event.accepted = true;
        } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
            if (slider.focus) {
                slider.focus = false;
                focusChanged();
                event.accepted = true;
            }
        }
    }

    Row {
        id: row
        spacing: 10

        Icon {
            id: icon
            icon: IdleService.idleInhibitorEnabled ? "coffee" : BrightnessService.brightnessPercent <= 100 ? "brightness_6" : BrightnessService.brightnessPercent <= 80 ? "brightness_5" : BrightnessService.brightnessPercent <= 60 ? "brightness_4" : BrightnessService.brightnessPercent <= 40 ? "brightness_3" : BrightnessService.brightnessPercent <= 20 ? "brightness_2" : "brightness_1"
            size: 24
            iconColor: root.accentColor
            anchors.verticalCenter: parent.verticalCenter

            Rectangle {
                anchors.centerIn: parent
                width: parent.width + 10
                height: parent.height + 10
                radius: 20
                color: "transparent"
                border.color: root.accentColor
                border.width: 2
                visible: root.activeFocus
            }

            MouseArea {
                anchors.fill: parent
                onClicked: IdleService.caffeinate()
            }
        }

        Slider {
            id: slider
            value: BrightnessService.brightnessPercent
            from: 0
            to: 100
            anchors.verticalCenter: parent.verticalCenter
            stepSize: 1
            activeFocusOnTab: false
            Keys.onUpPressed: event.accepted = false
            Keys.onDownPressed: event.accepted = false

            Keys.onPressed: event => {
                if (event.key === Qt.Key_J || event.key === Qt.Key_K) {
                    event.accepted = false;
                } else if (event.key === Qt.Key_H) {
                    // call your service directly:
                    BrightnessService.decreaseBrightness(slider.stepSize);  // or Audio.setVolume(slider.value, "output") etc.
                    event.accepted = true;
                } else if (event.key === Qt.Key_L) {
                    BrightnessService.increaseBrightness(slider.stepSize);
                    event.accepted = true;
                } else if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
                    IdleService.caffeinate();
                    event.accepted = true;
                }
            }

            onMoved: {
                BrightnessService.setBrightness(slider.value);
            }

            background: Rectangle {
                color: root.inactiveAccentColor
                implicitWidth: root.sliderWidth - 20 - icon.size - percentText.width
                implicitHeight: 5
                radius: 20

                Rectangle {
                    color: root.accentColor
                    width: slider.value * (parent.width / 100)
                    height: parent.height
                    radius: 20
                }
            }

            handle: Rectangle {
                color: "white"
                width: 10
                height: width
                radius: 20
                x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
                y: slider.topPadding + slider.availableHeight / 2 - height / 2
                border.color: slider.activeFocus ? "white" : root.accentColor
                Rectangle {
                    visible: slider.activeFocus || sliderMouseArea.containsMouse
                    anchors.centerIn: parent
                    width: 20
                    height: width
                    radius: 20
                    color: "transparent"
                    border.color: root.accentColor
                    border.width: 2
                }

                MouseArea {
                    id: sliderMouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onPressed: mouse => mouse.accepted = false
                }
            }
        }

        Text {
            id: percentText
            text: BrightnessService.brightnessPercent + "%"
            font.pixelSize: 14
            font.weight: Font.Bold
            color: root.accentColor
            width: font.pixelSize * 3
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
