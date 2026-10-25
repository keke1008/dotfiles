import QtQuick
import QtQuick.Layouts
import Quickshell

import qs.components
import qs.configs
import qs.states

Card {
    width: parent.width

    ColumnLayout {
        implicitWidth: parent.width

        RowLayout {
            Layout.fillWidth: true

            TextPadding {
                Typography {
                    text: "Wi-Fi"
                    fontSize: FontSize.md
                }
            }

            Item {
                Layout.fillWidth: true
            }

            IconButton {
                disabled: !WifiState.enabled
                onClicked: {
                    WifiState.toggleEnabled();
                }

                glyph: WifiState.enabled ? "󰤥" : "󰤯"
            }
        }

        HorizontalDivider {}

        Repeater {
            implicitWidth: parent.width
            model: ScriptModel {
                values: WifiState.networks
                objectProp: "name"
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: Spacing.sm

                TextPadding {
                    square: true
                    Typography {
                        text: modelData.state === "Connected" ? "" : ""
                        color: Colors.primary
                    }
                }

                TextPadding {
                    Typography {
                        text: modelData.name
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
