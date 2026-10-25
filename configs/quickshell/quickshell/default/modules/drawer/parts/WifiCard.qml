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

            ClickableArea {
                required property var modelData

                Layout.fillWidth: true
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
