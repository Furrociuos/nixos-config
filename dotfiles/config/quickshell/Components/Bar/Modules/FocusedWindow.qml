import QtQuick
import Quickshell
import Quickshell.Widgets
import QtQuick.Layouts
import Quickshell.Wayland
import "../../../Elements"

ModuleBackground {
    id: root
    required property string font
    required property color fontColor

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 8
        height: 28

        IconImage {
            id: appIcon
            property string icon: ToplevelManager.activeToplevel?.appId ? "image://icon/" + DesktopEntries.byId(ToplevelManager.activeToplevel.appId)?.icon : ""
            source: appIcon.icon
            visible: (ToplevelManager.activeToplevel?.appId != undefined || ToplevelManager.activeToplevel?.title != undefined) && appIcon?.source != "image://icon/undefined"
            Layout.preferredHeight: 28
            Layout.preferredWidth: 28
        }

        Icon {
            id: fallbackIcon
            icon: "select_window"
            iconColor: root.fontColor
            size: 24
            visible: !appIcon.visible
        }

        Text {
            text: ToplevelManager.activeToplevel?.title || "Empty Workspace"
            font.pixelSize: 16
            font.family: root.font
            color: root.fontColor
            Layout.maximumWidth: 500
            elide: Text.ElideRight
            clip: true
        }
    }
}
