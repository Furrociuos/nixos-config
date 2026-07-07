pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: root
    exclusiveZone: 0

    required property color backgroundColor
    required property color containerColor
    required property color accentColor
    required property color fontColor

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    visible: false
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: root.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    IpcHandler {
        target: "clipboard"
        function toggle() {
            clipboard.updateItems();
            root.visible = !root.visible;
            listView.currentIndex = 0;
            mainColumn.focusIndex = 0;
        }
    }

    ClipboardProcess {
        id: clipboard
        clipboardTextField: searchField
        itemsList: listView
    }

    Rectangle {
        id: mainContainer
        color: root.backgroundColor
        radius: 20
        anchors.centerIn: parent
        border.color: root.accentColor

        width: mainColumn.width + 40
        height: mainColumn.height + 40

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        Column {
            id: mainColumn
            anchors.centerIn: parent
            width: 600
            spacing: 20

            property int focusIndex: 0

            Keys.onPressed: event => {
                if (!searchField.focus) {
                    if (event.key === Qt.Key_Slash) {
                        focusIndex = 1;
                        listView.currentIndex = -1;
                        event.accepted = true;
                    } else if (event.key === Qt.Key_K || event.key === Qt.Key_Up) {
                        if (listView.count > 0) {
                            listView.decrementCurrentIndex();
                            event.accepted = true;
                        }
                    } else if (event.key === Qt.Key_J || event.key === Qt.Key_Down) {
                        if (listView.count > 0) {
                            listView.incrementCurrentIndex();
                            event.accepted = true;
                        }
                    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Space) {
                        root.visible = false;
                        clipboard.copyEntry(listView.model[listView.currentIndex].id);
                        searchField.text = "";
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) {
                        root.visible = false;
                        event.accepted = true;
                    }
                }
            }

            Rectangle {
                id: searchBar
                color: root.containerColor
                radius: 20
                border.color: root.accentColor
                width: mainColumn.width
                height: searchField.height + 10
                anchors.horizontalCenter: parent.horizontalCenter
                TextField {
                    id: searchField
                    placeholderText: "Search..."
                    placeholderTextColor: root.accentColor
                    color: "white"
                    font.pixelSize: 20
                    anchors.centerIn: parent
                    width: searchBar.width - 35
                    height: font.pixelSize + 10
                    focus: mainColumn.focusIndex === 1
                    background: Rectangle {
                        color: "transparent"
                    }
                    onTextChanged: {
                        if (!searchField.text.includes(":")) {
                            clipboard.updateFoundItems();
                        }
                    }

                    Keys.onPressed: event => {
                        if (event.key === Qt.Key_Escape || event.key === Qt.Key_Return) {
                            if (searchField.focus) {
                                if (event.key === Qt.Key_Return && searchField.text === ":clear") {
                                    clipboard.clearClipboard();
                                    searchField.text = "";
                                    root.visible = false;
                                    event.accepted = true;
                                } else {
                                    mainColumn.focusIndex = 0;
                                    event.accepted = true;
                                }
                            }
                        }
                    }
                }
            }

            Rectangle {
                id: clipboardArea
                width: mainContainer.width - 40
                height: 500
                radius: 20
                anchors.horizontalCenter: parent.horizontalCenter
                color: "transparent"

                ScrollView {
                    id: clipboardList
                    anchors.fill: parent
                    clip: true
                    focus: mainColumn.focusIndex === 0
                    ScrollBar.vertical.policy: ScrollBar.AsNeeded
                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                    ListView {
                        id: listView
                        anchors.fill: parent
                        width: parent.width
                        currentIndex: -1
                        model: clipboard.foundItems
                        clip: true
                        spacing: 10

                        delegate: Rectangle {
                            id: itemContainer
                            required property int index
                            required property var modelData
                            width: parent.width
                            height: itemText.height + 20
                            color: root.containerColor
                            radius: 20

                            Rectangle {
                                id: itemFocus
                                anchors.fill: parent
                                color: "transparent"
                                border.color: root.accentColor
                                radius: 20
                                visible: parent.index === listView.currentIndex
                            }

                            Text {
                                id: itemText
                                text: parent.modelData.content
                                anchors.centerIn: parent
                                font.pixelSize: 16
                                wrapMode: Text.Wrap
                                color: "white"
                                width: parent.width - 35
                            }

                            MouseArea {
                                id: itemMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    listView.currentIndex = parent.index;
                                }
                                onClicked: {
                                    listView.currentIndex = parent.index;
                                    root.visible = false;
                                    clipboard.copyEntry(parent.modelData.id);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
