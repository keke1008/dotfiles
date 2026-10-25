import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    id: root

    required property var device
    required property var devices
    required property string glyph
    property int maxVolume: 100

    signal selectDevice(var nodeId)

    readonly property int __volume: Math.round(root.device.volume * 100)

    trailing: [
        IconButton {
            disabled: root.device.muted
            onClicked: {
                AudioState.setMute(root.device.id, !root.device.muted);
            }
            glyph: root.glyph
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

    ColumnLayout {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: root.devices

            ListItem {
                required property var modelData

                label: modelData.name
                selected: modelData.default
                onClicked: root.selectDevice(modelData.id)
            }
        }
    }
}
