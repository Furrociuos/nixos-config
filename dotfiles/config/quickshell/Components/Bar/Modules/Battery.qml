import QtQuick
import "../../../Elements"
import "../../../Services"
import "../../../Menus"

ModuleBackground {
    id: root
    required property string font
    required property color fontColor
    required property color accentColor

    MouseArea {
        id: batteryMouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            batteryMenu.toggle();
        }
        cursorShape: Qt.PointingHandCursor
    }

    BatteryMenu {
        id: batteryMenu
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        accentColor: matugen.primary
        fontColor: matugen.foregroundPrimary
        errorColor: matugen.error
    }

    Behavior on width {
        NumberAnimation {
            duration: 400
            easing.type: Easing.InOutQuad
        }
    }

    Row {
        id: row
        anchors.centerIn: parent
        height: 28

        Item {
            id: icon
            implicitHeight: 30
            implicitWidth: 30
            anchors.verticalCenter: parent.verticalCenter

            Icon {
                id: batteryBackground
                icon: "battery_android_full"
                size: 32
                iconColor: root.accentColor
                opacity: 0.5
                anchors.verticalCenter: parent.verticalCenter
            }

            Icon {
                id: batteryIcon
                icon: Battery.batPercent < 20 ? "battery_android_1" : Battery.batPercent < 40 ? "battery_android_2" : Battery.batPercent < 60 ? "battery_android_3" : Battery.batPercent < 80 ? "battery_android_5" : Battery.batPercent < 95 ? "battery_android_6" : "battery_android_full"
                size: batteryBackground.size
                iconColor: root.accentColor
                anchors.centerIn: batteryBackground

                Text {
                    text: Battery.batPercent
                    visible: batteryMouseArea.containsMouse || !Battery.isCharging
                    anchors.verticalCenter: parent.verticalCenter
                    font.family: root.font
                    font.pixelSize: parent.size - 20
                    font.weight: Font.Bold
                    opacity: visible ? 1 : 0
                    color: root.fontColor
                    anchors.centerIn: parent
                    anchors.horizontalCenterOffset: -1.5

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 350
                            easing.type: Easing.InOutCubic
                        }
                    }
                }

                Icon {
                    id: chargeIcon
                    icon: Battery.batPercent < 100 ? "bolt" : "check"
                    iconColor: root.fontColor
                    size: parent.size - 16
                    opacity: batteryMouseArea.containsMouse ? 0 : 1 && Battery.isCharging ? 1 : 0
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: -1
                    anchors.horizontalCenterOffset: -1

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 350
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
            }
        }
    }
}
