pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Networking

Singleton {
    id: root

    property var __device: {
        return Networking.devices.values.filter(dev => dev.type == DeviceType.Wifi)[0];
    }

    property var networks: {
        return __device?.networks.values.map(net => ({
                    name: net.name,
                    state: ConnectionState.toString(net.state),
                    strength: net.signalStrength,
                    stateChanging: net.stateChanging,
                    // Unknown secured networks need a password, which this UI cannot ask for.
                    connectable: net.connected || net.known || net.security === WifiSecurityType.Open
                })) ?? [];
    }

    property var connectedNetwork: {
        return networks.find(net => net.state === "Connected");
    }

    function toggleConnection(name) {
        const net = __device?.networks.values.find(net => net.name === name);
        if (!net || net.stateChanging) {
            return;
        }

        if (net.connected) {
            net.disconnect();
        } else {
            net.connect();
        }
    }

    property bool enabled: Networking.wifiEnabled
    function toggleEnabled() {
        Networking.wifiEnabled = !Networking.wifiEnabled;
    }
}
