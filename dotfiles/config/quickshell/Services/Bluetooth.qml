pragma Singleton
pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Bluetooth

Singleton {
    id: root

    readonly property bool enabled: Bluetooth.defaultAdapter?.enabled ?? false
    readonly property bool isConnected: Bluetooth.devices?.values.find(d => d.connected)?.connected ?? false

    function toggle() {
        Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled;
    }
}
