import QtQuick
import Quickshell
import Quickshell.Wayland
import "../../../../Elements"
import "../../../../Services"

PanelWindow {
    id: root
    exclusionMode: ExclusionMode.Ignore

    required property color backgroundColor
    required property color containerColor
    required property color accentColor
    required property color fontColor
    required property color errorColor

    anchors {
        top: true
        right: true
        left: true
        bottom: true
    }

    visible: false
    color: "transparent"

    function toggle() {
        visible = !visible;
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "shell:battery"

    Rectangle {
        id: mainContainer
        color: root.backgroundColor
        border.color: root.accentColor

        height: 275
        width: 500

        anchors {
            top: parent.top
            right: parent.right
            topMargin: 50
            rightMargin: 25
        }
        radius: 20

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Column {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            spacing: 20

            Rectangle {
                id: batteryInfoContainer
                color: root.containerColor
                height: 75
                width: 450
                radius: 20

                Item {
                    id: icon
                    implicitHeight: 75
                    implicitWidth: 75
                    anchors.verticalCenter: parent.verticalCenter

                    Icon {
                        id: batteryBackground
                        icon: "battery_android_full"
                        size: parent.implicitHeight
                        iconColor: root.accentColor
                        opacity: 0.5
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.left
                        anchors.horizontalCenterOffset: 60
                    }

                    Icon {
                        id: batteryIcon
                        icon: Battery.batPercent < 20 ? "battery_android_1" : Battery.batPercent < 40 ? "battery_android_2" : Battery.batPercent < 60 ? "battery_android_3" : Battery.batPercent < 80 ? "battery_android_5" : Battery.batPercent < 95 ? "battery_android_6" : "battery_android_full"
                        size: batteryBackground.size
                        iconColor: root.accentColor
                        anchors.centerIn: batteryBackground

                        Text {
                            text: Battery.batPercent
                            visible: !Battery.isCharging
                            anchors.verticalCenter: parent.verticalCenter
                            font.pixelSize: parent.size - 50
                            font.weight: Font.Bold
                            opacity: visible ? 1 : 0
                            color: root.fontColor
                            anchors.centerIn: parent
                            anchors.horizontalCenterOffset: -5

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
                            size: parent.size - 40
                            opacity: Battery.isCharging ? 1 : 0
                            anchors.centerIn: parent
                            anchors.horizontalCenterOffset: -4.5

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: 350
                                    easing.type: Easing.InOutCubic
                                }
                            }
                        }
                    }
                }

                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.horizontalCenterOffset: 35
                    spacing: 20

                    Text {
                        text: "Power: " + Battery.batWattage.toFixed(2) + " W"
                        font.pixelSize: 18
                        font.weight: Font.Bold
                        color: Battery.isCharging ? root.accentColor : !Battery.isCharging ? root.errorColor : "white"
                    }

                    Text {
                        text: "Health: " + Battery.batHealth + "%"
                        font.pixelSize: 18
                        font.weight: Font.Bold
                        color: "white"
                    }
                }
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 20
                Rectangle {
                    id: powerSaveButton
                    color: (Battery.currentProfile === Battery.powerSaveProfile || powerSaveButtonMouseArea.containsMouse) ? root.accentColor : root.containerColor
                    width: 135
                    height: 135
                    radius: 20

                    Column {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 10
                        Icon {
                            icon: "eco"
                            iconColor: powerSaveButton.color == root.accentColor ? root.fontColor : "white"
                            anchors.horizontalCenter: parent.horizontalCenter
                            size: 48
                        }
                        Text {
                            text: "Power Saving"
                            color: powerSaveButton.color == root.accentColor ? root.fontColor : "white"
                            font.pixelSize: 16
                        }
                    }

                    MouseArea {
                        id: powerSaveButtonMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            Battery.setMode(Battery.powerSaveProfile);
                        }
                    }
                }
                Rectangle {
                    id: balancedButton
                    color: (Battery.currentProfile === Battery.balancedProfile || balancedButtonMouseArea.containsMouse) ? root.accentColor : root.containerColor
                    width: 135
                    height: 135
                    radius: 20

                    Column {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 10
                        Icon {
                            icon: "balance"
                            iconColor: balancedButton.color == root.accentColor ? root.fontColor : "white"
                            anchors.horizontalCenter: parent.horizontalCenter
                            size: 48
                        }
                        Text {
                            text: "Balanced"
                            color: balancedButton.color == root.accentColor ? root.fontColor : "white"
                            font.pixelSize: 16
                        }
                    }

                    MouseArea {
                        id: balancedButtonMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            Battery.setMode(Battery.balancedProfile);
                        }
                    }
                }
                Rectangle {
                    id: performanceButton
                    color: (Battery.currentProfile === Battery.performanceProfile || performanceButtonMouseArea.containsMouse) ? root.accentColor : root.containerColor
                    width: 135
                    height: 135
                    radius: 20

                    Column {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 10
                        Icon {
                            icon: "bolt"
                            iconColor: performanceButton.color == root.accentColor ? root.fontColor : "white"
                            anchors.horizontalCenter: parent.horizontalCenter
                            size: 48
                        }
                        Text {
                            text: "Performance"
                            color: performanceButton.color == root.accentColor ? root.fontColor : "white"
                            font.pixelSize: 16
                        }
                    }

                    MouseArea {
                        id: performanceButtonMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            Battery.setMode(Battery.performanceProfile);
                        }
                    }
                }
            }
        }
    }
}
