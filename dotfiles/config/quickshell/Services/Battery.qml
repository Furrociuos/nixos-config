pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import Quickshell.Io

Singleton {
    id: root

    readonly property bool isCharging: !UPower.onBattery
    readonly property int batPercent: Math.round(UPower.displayDevice.percentage * 100)
    readonly property real batWattage: UPower.displayDevice.changeRate

    Process {
        id: healthProc
        command: ["bash", "-c", "upower -i $(upower -e | grep BAT) | grep capacity | awk '{print $2}' | tr -d '%'"]
        running: true
        stdout: SplitParser {
            onRead: data => root._batHealth = Math.round(parseFloat(data))
        }
    }

    property real _batHealth: 0
    readonly property real batHealth: _batHealth
    readonly property var currentProfile: PowerProfiles.profile

    readonly property var powerSaveProfile: PowerProfile.PowerSaver
    readonly property var balancedProfile: PowerProfile.Balanced
    readonly property var performanceProfile: PowerProfile.Performance

    function setMode(mode) {
        PowerProfiles.profile = mode;
    }
}
