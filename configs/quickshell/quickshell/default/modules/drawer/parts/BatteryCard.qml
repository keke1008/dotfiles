import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Loader {
    Layout.fillWidth: true
    active: PowerState.battery !== undefined

    sourceComponent: Card {
        title: "Battery"
        trailing: [
            TextPadding {
                visible: PowerState.battery.charging
                square: true
                Typography {
                    text: "󱐋"
                    fontSize: FontSize.md
                    color: Colors.primary
                }
            },
            Rectangle {
                visible: PowerState.battery.charging && PowerState.enablePowerProfile
                Layout.fillHeight: true
                Layout.leftMargin: Spacing.sm
                Layout.rightMargin: Spacing.sm
                implicitWidth: 1
                color: Colors.border
            },
            Loader {
                active: PowerState.enablePowerProfile
                sourceComponent: Row {
                    spacing: 0
                    Repeater {
                        id: profileRepeater
                        property var profileIcons: {
                            "PowerSaver": "󰋑",
                            "Balanced": "󰁹",
                            "Performance": "󰈸"
                        }
                        model: Object.keys(profileIcons)

                        IconButton {
                            required property var modelData
                            selected: modelData === PowerState.powerProfile
                            onClicked: PowerState.setPowerProfile(modelData)

                            glyph: profileRepeater.profileIcons[modelData]
                        }
                    }
                }
            }
        ]

        RowLayout {
            width: parent.width
            spacing: Spacing.lg

            Typography {
                text: `${PowerState.battery.energyPercentage.toFixed(1)}%`
            }

            Meter {
                value: PowerState.battery.energyRatio
                fillColor: {
                    if (PowerState.battery.energyRatio < 0.1) {
                        return Colors.error;
                    } else if (PowerState.battery.energyRatio < 0.2) {
                        return Colors.warning;
                    } else {
                        return Colors.info;
                    }
                }
            }
        }
    }
}
