import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

PanelWindow {
    id: root

    required property color backgroundColor
    required property color containerColor
    required property color accentColor
    required property color inactiveAccentColor
    required property color fontColor
    required property color errorColor

    property bool isVisible: false
    property bool isBar: false

    anchors {
        top: true
        right: true
        left: true
        bottom: true
    }

    visible: isVisible
    color: "transparent"

    function barToggle() {
        isVisible = !isVisible;
        isBar = true;
        mainColumn.currentColumnIndex = 0;
        mainColumn.currentRowIndex = 0;
    }

    WlrLayershell.keyboardFocus: isVisible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    MouseArea {
        anchors.fill: parent
        onClicked: root.barToggle()
    }

    IpcHandler {
        target: "controlcenter"
        function toggle(): void {
            root.isVisible = !root.isVisible;
            root.isBar = false;
            mainColumn.currentColumnIndex = 0;
            mainColumn.currentRowIndex = 0;
        }
    }

    WlrLayershell.layer: WlrLayer.Overlay
    exclusiveZone: 0

    Rectangle {
        id: mainContainer
        color: root.backgroundColor
        border.color: root.accentColor
        anchors {
            top: root.isBar ? parent.top : undefined
            right: root.isBar ? parent.right : undefined
            topMargin: root.isBar ? 10 : 0
            rightMargin: root.isBar ? 10 : 0
            centerIn: !root.isBar ? parent : undefined
        }
        width: mainColumn.width + 40
        height: mainColumn.height + 40
        radius: 20

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Column {
            id: mainColumn

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: 400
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
                    root.isVisible = false;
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
                    onClosePanel: root.isVisible = false
                    onFocusChanged: {
                        mainColumn.focus = true;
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
                    onClosePanel: root.isVisible = false
                    onFocusChanged: {
                        mainColumn.focus = true;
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
                    containerColor: root.containerColor
                    accentColor: root.accentColor
                    inactiveAccentColor: root.inactiveAccentColor
                    fontColor: root.fontColor
                    buttonWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.isVisible = false
                    focus: mainColumn.currentRowIndex == 2 && mainColumn.currentColumnIndex == 0 ? true : false
                }
                BluetoothButton {
                    id: bluetoothButton
                    containerColor: root.containerColor
                    accentColor: root.accentColor
                    inactiveAccentColor: root.inactiveAccentColor
                    fontColor: root.fontColor
                    buttonWidth: (mainColumn.width / 2) - (parent.spacing / 2)
                    onClosePanel: root.isVisible = false
                    focus: mainColumn.currentRowIndex == 2 && mainColumn.currentColumnIndex == 1 ? true : false
                }
            }
        }
    }
}
