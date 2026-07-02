import QtQuick
import "../../../Menus/ControlCenter" as ControlCenter
import "../../../Services"
import "../../../Elements"

ModuleBackground {
    id: root
    required property string font
    required property color fontColor
    required property color accentColor

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            controlCenterPanel.barToggle();
        }
        cursorShape: Qt.PointingHandCursor
    }

    ControlCenter.Panel {
        id: controlCenterPanel
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        accentColor: matugen.primary
        inactiveAccentColor: matugen.primaryContainer
        fontColor: matugen.foregroundPrimary
        errorColor: matugen.error
    }

    Row {
        id: row
        anchors.centerIn: parent
        height: 28
        spacing: 6

        Icon {
            icon: "local_cafe"
            size: 20
            iconColor: root.accentColor
            visible: IdleService.idleInhibitorEnabled
            anchors.verticalCenter: parent.verticalCenter
        }

        Icon {
            icon: Network.isWired ? "cable" : Network.signalIcon
            size: 20
            iconColor: root.accentColor
            anchors.verticalCenter: parent.verticalCenter
        }

        Icon {
            icon: Bluetooth.isConnected ? "bluetooth_connected" : Bluetooth.enabled ? "bluetooth" : "bluetooth_disabled"
            size: 20
            iconColor: root.accentColor
            anchors.verticalCenter: parent.verticalCenter
        }

        Item {
            id: volumeWrapper
            height: parent.height
            width: volumeIcon.width

            Icon {
                id: volumeIcon
                icon: Audio.outputIsMuted ? "volume_off" : Audio.volumePercent >= 50 ? "volume_up" : Audio.volumePercent >= 25 ? "volume_down" : "volume_mute"
                size: 20
                iconColor: root.accentColor
                anchors.verticalCenter: parent.verticalCenter
                opacity: !mouseArea.containsMouse ? 1 : 0.25

                Behavior on opacity {
                    NumberAnimation {
                        duration: 100
                        easing.type: Easing.OutCubic
                    }
                }
            }

            Text {
                id: volumeText
                text: Audio.volumePercent
                anchors.verticalCenter: parent.verticalCenter
                font.family: root.font
                font.weight: Font.Bold
                color: root.accentColor
                font.pixelSize: 14
                opacity: volumeIcon.opacity < 1 ? 1 : 0
                visible: volumeIcon.opacity < 1

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutCubic
                    }
                }
            }
        }
    }
}
