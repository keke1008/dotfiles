import QtQuick
import Quickshell

import qs.components
import qs.configs
import qs.states

Row {
    id: root

    IconButton {
        disabled: !WifiState.enabled
        onClicked: WifiState.toggleEnabled()

        square: false
        verticalPadding: 0
        glyph: Icons.wifi
    }

    TextPadding {
        verticalPadding: 0
        PhasedIcon {
            icons: ["󰲜", "󰛳"]
            value: WiredNetworkState.connectedNetwork !== undefined
            color: WiredNetworkState.connectedNetwork ? Colors.foreground0 : Colors.disabled
            fontSize: FontSize.md
        }
    }

    IconButton {
        disabled: !BluetoothState.enabled
        onClicked: BluetoothState.toggleEnabled()

        square: false
        verticalPadding: 0
        glyph: Icons.bluetooth
    }

    IconButton {
        disabled: AudioState.defaultSink === undefined || AudioState.defaultSink.muted
        onClicked: AudioState.setMute(AudioState.defaultSink.id, !AudioState.defaultSink.muted)

        square: false
        verticalPadding: 0
        glyph: Icons.sink
    }

    IconButton {
        disabled: AudioState.defaultSource === undefined || AudioState.defaultSource.muted
        onClicked: AudioState.setMute(AudioState.defaultSource.id, !AudioState.defaultSource.muted)

        square: false
        verticalPadding: 0
        glyph: Icons.source
    }

    Loader {
        active: PowerState.battery !== undefined
        sourceComponent: TextPadding {
            verticalPadding: 0
            BatteryIcon {
                value: (PowerState.battery.energyRatio)
                charging: PowerState.battery.charging
                fontSize: FontSize.md
            }
        }
    }

    TextPadding {
        verticalPadding: 0
        Typography {
            text: Qt.formatDateTime(TimeState.time, "hh:mm")
            fontSize: FontSize.md
        }
    }
}
