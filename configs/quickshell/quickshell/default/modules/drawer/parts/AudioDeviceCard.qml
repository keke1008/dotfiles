import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    id: root

    required property var device
    required property var devices
    required property string mutedGlyph
    required property string unmutedGlyph
    property int maxVolume: 100

    signal selectDevice(var nodeId)

    readonly property int __volume: Math.round(root.device.volume * 100)

    trailing: [
        IconButton {
            disabled: root.device.muted
            onClicked: {
                AudioState.setMute(root.device.id, !root.device.muted);
            }
            glyph: root.device.muted ? root.mutedGlyph : root.unmutedGlyph
        },
        Slider {
            id: volumeSlider
            Layout.fillWidth: true

            from: 0
            to: root.maxVolume
            stepSize: 1
            snapMode: Slider.SnapAlways
            value: root.__volume
            disabled: root.device.muted

            onMoved: {
                AudioState.setVolume(root.device.id, volumeSlider.value / 100);
            }
        },
        TextPadding {
            Typography {
                text: `${`${root.__volume}`.padStart(`${root.maxVolume}`.length, ' ')}%`
            }
        }
    ]

    Column {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: root.devices

            ClickableArea {
                required property var modelData

                width: parent.width
                height: childrenRect.height
                radius: Radius.md
                onClicked: {
                    root.selectDevice(modelData.id);
                }

                Row {
                    width: parent.width
                    height: childrenRect.height
                    spacing: Spacing.sm

                    TextPadding {
                        square: true
                        Typography {
                            text: modelData.default ? "" : ""
                            color: Colors.primary
                        }
                    }

                    TextPadding {
                        Typography {
                            text: modelData.name
                        }
                    }
                }
            }
        }
    }
}
