pragma Singleton
pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Networking

Singleton {
    id: root

    readonly property bool enabled: Networking.wifiEnabled

    readonly property bool isWired: Networking.devices.values.find(d => d instanceof WiredDevice)?.hasLink ?? false

    property WifiDevice wifiDevice: Networking.devices.values.find(d => d instanceof WifiDevice) ?? null

    readonly property string networkName: {
        const devices = Networking.devices.values;
        for (const device of devices) {
            if (device.type !== DeviceType.Wifi)
                continue;
            const networks = device.networks.values;
            for (const network of networks) {
                if (network.connected)
                    return network.name;
            }
        }
        return "";
    }

    readonly property real signalStrength: {
        const devices = Networking.devices.values;
        for (const device of devices) {
            if (device.type !== DeviceType.Wifi)
                continue;
            const networks = device.networks.values;
            for (const network of networks) {
                if (network.connected)
                    return network.signalStrength;
            }
        }
        return 0;
    }

    readonly property string signalIcon: {
        if (isWired) return "cable";
        if (!enabled) return "android_wifi_3_bar_off";
        if (networkName === "") return "android_wifi_3_bar_question";
        if (signalStrength >= 0.6) return "android_wifi_3_bar";
        if (signalStrength >= 0.2) return "wifi_2_bar";
        if (signalStrength > 0) return "wifi_1_bar";
        if (signalStrength === 0) return "android_wifi_3_bar_alert"
    }

    function toggle() {
        Networking.wifiEnabled = !Networking.wifiEnabled;
    }
}
