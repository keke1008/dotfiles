import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    title: "Bluetooth"
    trailing: IconButton {
        disabled: !BluetoothState.enabled
        onClicked: {
            BluetoothState.toggleEnabled();
        }

        glyph: Icons.bluetooth
    }

    ColumnLayout {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: BluetoothState.devices

            ListItem {
                required property var modelData

                label: modelData.name
                selected: modelData.connected
                busy: !modelData.connected && modelData.stateUpdating
                onClicked: BluetoothState.toggleConnection(modelData.address)

                TextPadding {
                    visible: modelData.battery !== undefined
                    horizontalPadding: 0
                    Typography {
                        text: `${Math.round((modelData.battery ?? 0) * 100)}%`
                    }
                }

                TextPadding {
                    visible: modelData.battery !== undefined
                    BatteryIcon {
                        value: modelData.battery ?? 0
                        fontSize: FontSize.md
                    }
                }
            }
        }
    }
}
