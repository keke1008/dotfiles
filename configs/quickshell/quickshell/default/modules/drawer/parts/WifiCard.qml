import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    title: "Wi-Fi"
    trailing: IconButton {
        disabled: !WifiState.enabled
        onClicked: {
            WifiState.toggleEnabled();
        }

        glyph: Icons.wifi
    }

    ColumnLayout {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: WifiState.networks

            ListItem {
                required property var modelData

                label: modelData.name
                selected: modelData.state === "Connected"
                busy: modelData.stateChanging
                active: modelData.connectable
                onClicked: WifiState.toggleConnection(modelData.name)

                TextPadding {
                    Typography {
                        text: Math.ceil(modelData.strength * 100) + "%"
                    }
                }
            }
        }
    }
}
