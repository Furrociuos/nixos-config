pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import "../../../Elements"

ModuleBackground {
    id: root

    property var parentWindow

    RowLayout {
        id: row
        spacing: 4
        height: 28
        anchors.centerIn: parent

        Repeater {
            model: SystemTray.items

            delegate: Item {
                id: trayItem
                required property SystemTrayItem modelData
                width: 18
                height: width

                IconImage {
                    anchors.fill: parent
                    source: modelData.icon
                    // Use IconImage from Quickshell.Widgets for better icon resolution
                }

                MouseArea {
                    anchors.fill: parent
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    cursorShape: Qt.PointingHandCursor

                    onClicked: mouse => {
                        // map the click position all the way up to the window root
                        var pos = mapToItem(null, mouse.x, mouse.y);

                        if (mouse.button === Qt.RightButton) {
                            if (trayItem.modelData.hasMenu)
                                trayItem.modelData.display(root.parentWindow, pos.x, pos.y);
                        } else {
                            if (!trayItem.modelData.onlyMenu)
                                trayItem.modelData.activate();
                            else if (trayItem.modelData.hasMenu)
                                trayItem.modelData.display(root.parentWindow, pos.x, pos.y);
                        }
                    }
                }
            }
        }
    }
}
