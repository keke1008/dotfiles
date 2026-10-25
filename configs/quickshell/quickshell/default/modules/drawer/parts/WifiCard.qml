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

        glyph: WifiState.enabled ? "󰤥" : "󰤯"
    }

    Column {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: WifiState.networks

            ClickableArea {
                required property var modelData

                width: parent.width
                radius: Radius.md
                active: modelData.connectable
                onClicked: {
                    WifiState.toggleConnection(modelData.name);
                }

                RowLayout {
                    width: parent.width
                    spacing: Spacing.sm

                    TextPadding {
                        square: true
                        visible: !modelData.stateChanging
                        Typography {
                            text: modelData.state === "Connected" ? "" : ""
                            color: Colors.primary
                        }
                    }

                    TextPadding {
                        square: true
                        visible: modelData.stateChanging
                        ProgressIcon {}
                    }

                    TextPadding {
                        Typography {
                            text: modelData.name
                            color: modelData.connectable ? Colors.foreground0 : Colors.disabled
                        }
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    TextPadding {
                        Typography {
                            text: Math.ceil(modelData.strength * 100) + "%"
                        }
                    }
                }
            }
        }
    }
}
