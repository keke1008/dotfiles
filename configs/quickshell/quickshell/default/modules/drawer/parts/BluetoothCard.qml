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

        glyph: BluetoothState.enabled ? "󰂯" : "󰂲"
    }

    Column {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: BluetoothState.devices

            ClickableArea {
                required property var modelData

                width: parent.width
                height: childrenRect.height
                radius: Radius.md

                onClicked: {
                    BluetoothState.toggleConnection(modelData.address);
                }

                RowLayout {
                    width: parent.width
                    spacing: Spacing.sm

                    Component {
                        id: connectedIndicator
                        TextPadding {
                            square: true
                            Typography {
                                text: ""
                                color: Colors.primary
                            }
                        }
                    }

                    Component {
                        id: stateUpdateingIndicator
                        TextPadding {
                            square: true
                            ProgressIcon {}
                        }
                    }

                    Component {
                        id: disconnectedIndicator
                        TextPadding {
                            square: true
                            Typography {
                                text: ""
                            }
                        }
                    }

                    Loader {
                        sourceComponent: {
                            if (modelData.connected) {
                                return connectedIndicator;
                            } else if (modelData.stateUpdating) {
                                return stateUpdateingIndicator;
                            } else {
                                return disconnectedIndicator;
                            }
                        }
                    }

                    TextPadding {
                        Typography {
                            text: modelData.name
                        }
                    }

                    TextPadding {
                        Layout.fillWidth: true
                        Typography {}
                    }

                    Loader {
                        active: modelData.battery !== undefined
                        sourceComponent: RowLayout {
                            TextPadding {
                                horizontalPadding: 0
                                Typography {
                                    text: `${Math.round(modelData.battery * 100)}%`
                                }
                            }

                            TextPadding {
                                BatteryIcon {
                                    value: modelData.battery
                                    fontSize: FontSize.md
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
