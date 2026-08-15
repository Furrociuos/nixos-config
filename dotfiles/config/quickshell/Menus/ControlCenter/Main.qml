import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import "Buttons"
import "Sliders"

PanelWindow {
    id: root
    exclusionMode: ExclusionMode.Ignore

    required property color backgroundColor
    required property color altBackgroundColor
    required property color outline
    required property color accentColor
    required property color inactiveAccentColor
    required property color fontColor
    required property color errorColor

    property bool isBar: false

    anchors {
        top: true
        right: true
        bottom: true
        left: true
    }

    visible: false
    color: "transparent"

    function barToggle() {
        isBar = true;
        root.visible = !root.visible;
        mainColumn.forceActiveFocus();
        mainColumn.currentColumnIndex = 0;
        mainColumn.currentRowIndex = 0;
    }

    IpcHandler {
        target: "controlcenter"
        function toggle(): void {
            root.isBar = false;
            root.visible = !root.visible;
            mainColumn.currentColumnIndex = 0;
            mainColumn.currentRowIndex = 0;
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: isBar ? "shell:controlcenterbar" : "shell:controlcenter"
    WlrLayershell.keyboardFocus: root.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    Rectangle {
        id: mainContainer
        color: root.backgroundColor

        width: mainColumn.width + 40
        height: mainColumn.height + 40

        anchors {
            top: root.isBar ? parent.top : undefined
            right: root.isBar ? parent.right : undefined
            centerIn: !root.isBar ? parent : undefined
            topMargin: root.isBar ? 50 : 0
            rightMargin: root.isBar ? 25 : 0
        }
        radius: 20

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Column {
            id: mainColumn

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: 450
            spacing: 20

            property int currentRowIndex: 0
            property int currentColumnIndex: 0
            property int columnItemCount: mainColumn.children.length
            property int rowItemCount: 2

            Keys.onPressed: event => {
                if (event.key === Qt.Key_Up || event.key === Qt.Key_K) {
                    currentRowIndex = (currentRowIndex - 1 + columnItemCount) % columnItemCount;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Down || event.key === Qt.Key_J) {
                    currentRowIndex = (currentRowIndex + 1 + columnItemCount) % columnItemCount;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Left || event.key === Qt.Key_H) {
                    currentColumnIndex = (currentColumnIndex - 1 + rowItemCount) % rowItemCount;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Right || event.key === Qt.Key_L) {
                    currentColumnIndex = (currentColumnIndex + 1 + rowItemCount) % rowItemCount;
                    event.accepted = true;
                } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
                    root.visible = false;
                    event.accepted = true;
                }
            }

            BrightnessSlider {
                id: brightnessSlider

                accentColor: root.accentColor
                inactiveAccentColor: root.inactiveAccentColor
                sliderWidth: mainColumn.width
                anchors.horizontalCenter: parent.horizontalCenter
                onFocusChanged: {
                    mainColumn.focus = true;
                    mainColumn.currentRowIndex = 1;
                    mainColumn.currentRowIndex = 0;
                }
                focus: mainColumn.currentRowIndex == 0 ? true : false
            }

            Row {
                id: row_2
                spacing: 20
                anchors.horizontalCenter: parent.horizontalCenter

                SinkSlider {
                    id: sinkSlider
                    accentColor: root.accentColor
                    inactiveAccentColor: root.inactiveAccentColor
                    sliderWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.visible = false
                    onFocusChanged: {
                        mainColumn.forceActiveFocus();
                        mainColumn.currentRowIndex = 0;
                        mainColumn.currentColumnIndex = 0;
                        mainColumn.currentRowIndex = 1;
                        mainColumn.currentColumnIndex = 0;
                    }
                    focus: mainColumn.currentRowIndex == 1 && mainColumn.currentColumnIndex == 0 ? true : false
                }

                SourceSlider {
                    id: sourceSlider
                    accentColor: root.accentColor
                    inactiveAccentColor: root.inactiveAccentColor
                    sliderWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.visible = false
                    onFocusChanged: {
                        mainColumn.forceActiveFocus();
                        mainColumn.currentRowIndex = 0;
                        mainColumn.currentColumnIndex = 0;
                        mainColumn.currentRowIndex = 1;
                        mainColumn.currentColumnIndex = 1;
                    }
                    focus: mainColumn.currentRowIndex == 1 && mainColumn.currentColumnIndex == 1 ? true : false
                }
            }

            Row {
                id: row_3
                spacing: 20
                anchors.horizontalCenter: parent.horizontalCenter
                WiFiButton {
                    id: wifiButton
                    containerColor: root.altBackgroundColor
                    accentColor: root.accentColor
                    outline: root.outline
                    inactiveAccentColor: root.inactiveAccentColor
                    fontColor: root.fontColor
                    buttonWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.visible = false
                    focus: mainColumn.currentRowIndex == 2 && mainColumn.currentColumnIndex == 0 ? true : false
                }
                BluetoothButton {
                    id: bluetoothButton
                    containerColor: root.altBackgroundColor
                    accentColor: root.accentColor
                    outline: root.outline
                    inactiveAccentColor: root.inactiveAccentColor
                    fontColor: root.fontColor
                    buttonWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.visible = false
                    focus: mainColumn.currentRowIndex == 2 && mainColumn.currentColumnIndex == 1 ? true : false
                }
            }
        }
    }
}
