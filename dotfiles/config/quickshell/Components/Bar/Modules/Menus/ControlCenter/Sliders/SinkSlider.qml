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
        } else if (event.key === Qt.Key_M) {
            Audio.mute("output");
            event.accepted = true;
        }
    }

    Row {
        id: row
        spacing: 10

        Icon {
            id: icon
            icon: Audio.outputIsMuted ? "volume_off" : Audio.volumePercent >= 50 ? "volume_up" : Audio.volumePercent >= 25 ? "volume_down" : "volume_mute"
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
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: {
                    if (mouse.button === Qt.RightButton) {
                        tui.openPanel("wiremix -T playback output configuration");
                        root.closePanel();
                    } else {
                        Audio.mute("output");
                    }
                }
            }
        }

        Slider {
            id: slider
            value: Audio.volumePercent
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
                    Audio.decreaseVolume(slider.stepSize);
                    event.accepted = true;
                } else if (event.key === Qt.Key_L) {
                    Audio.increaseVolume(slider.stepSize);
                    event.accepted = true;
                } else if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
                    tui.openPanel("wiremix -T playback output configuration");
                    root.closePanel();
                    event.accepted = true;
                }
            }

            onMoved: {
                Audio.setVolume(slider.value, "output");
            }

            background: Rectangle {
                color: root.inactiveAccentColor
                implicitWidth: root.sliderWidth - 20 - percentText.width - icon.width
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
            text: Audio.volumePercent + "%"
            font.pixelSize: 14
            font.weight: Font.Bold
            width: font.pixelSize * 3
            color: root.accentColor
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
