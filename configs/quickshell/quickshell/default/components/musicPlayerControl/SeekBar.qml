import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

RowLayout {
    id: root

    required property var player

    spacing: Spacing.sm

    Typography {
        text: MusicPlayerState.formatTime(slider.pressed ? slider.value : root.player.position)
        color: Colors.foreground1
    }

    Slider {
        id: slider

        Layout.fillWidth: true
        visible: root.player.hasLength
        disabled: !root.player.canSeek

        from: 0
        to: root.player.hasLength ? root.player.length : 1

        // Stop following the player while the handle is being dragged.
        Binding {
            target: slider
            property: "value"
            value: root.player.position
            when: !slider.pressed
            restoreMode: Binding.RestoreNone
        }

        onPressedChanged: {
            if (!slider.pressed) {
                MusicPlayerState.setPosition(root.player.id, slider.value);
            }
        }
    }

    Item {
        Layout.fillWidth: true
        visible: !root.player.hasLength
    }

    Typography {
        visible: root.player.hasLength
        text: MusicPlayerState.formatTime(root.player.length)
        color: Colors.foreground1
    }
}
