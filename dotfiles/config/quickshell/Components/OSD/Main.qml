import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import "../../Services"

PanelWindow {
    id: root

    required property color backgroundColor
    required property color accentColor
    required property color inactiveAccentColor
    property bool isVisible: false

    anchors.bottom: true
    margins.bottom: 100

    implicitHeight: 75
    implicitWidth: volume.visible ? volume.width + 40 : brightness.visible ? brightness.width + 40 : 0
    visible: isVisible

    color: "transparent"

    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay

    Behavior on implicitWidth {
        NumberAnimation {
            duration: 50
            easing.type: Easing.InOutCubic
        }
    }

    IpcHandler {
        target: "volume"

        function increment(percent: int): void {
            root.isVisible = true;
            volume.isActive = true;
            brightness.isActive = false;
            Audio.volumePercent == 100 ? Audio.increaseVolume(0) : Audio.increaseVolume(percent);
            hideOSD.restart();
        }

        function decrement(percent: int): void {
            root.isVisible = true;
            volume.isActive = true;
            brightness.isActive = false;
            Audio.volumePercent == 0 ? Audio.decreaseVolume(0) : Audio.decreaseVolume(percent);
            hideOSD.restart();
        }

        function mute(device: string): void {
            root.isVisible = true;
            volume.isActive = true;
            brightness.isActive = false;
            Audio.mute(device);
            hideOSD.restart();
        }
    }

    IpcHandler {
        target: "brightness"

        function increment(percent: int): void {
            root.isVisible = true;
            brightness.isActive = true;
            volume.isActive = false;
            BrightnessService.increaseBrightness(percent);
            hideOSD.restart();
        }

        function decrement(percent: int): void {
            root.isVisible = true;
            brightness.isActive = true;
            volume.isActive = false;
            BrightnessService.decreaseBrightness(percent);
            hideOSD.restart();
        }
    }

    Timer {
        id: hideOSD
        interval: 1000
        onTriggered: {
            root.isVisible = false;
        }
    }

    Rectangle {
        anchors.fill: parent
        color: root.backgroundColor
        border.color: root.accentColor
        radius: 20

        Volume {
            id: volume
            property bool isActive: false
            accentColor: root.accentColor
            inactiveAccentColor: root.inactiveAccentColor
            visible: root.isVisible && isActive
        }

        Brightness {
            id: brightness
            property bool isActive: false
            accentColor: root.accentColor
            inactiveAccentColor: root.inactiveAccentColor
            visible: root.isVisible && isActive
        }
    }
}
