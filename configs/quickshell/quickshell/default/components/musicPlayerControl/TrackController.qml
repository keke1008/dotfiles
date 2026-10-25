import QtQuick

import qs.components
import qs.configs
import qs.states

Row {
    id: root

    required property var player

    spacing: Spacing.md

    IconButton {
        anchors.verticalCenter: parent.verticalCenter
        disabled: !root.player.canGoPrevious
        onClicked: {
            MusicPlayerState.skipPrevious(root.player.id);
        }
        glyph: "󰒮"
        fontSize: FontSize.lg
        padding: Spacing.md
    }

    Button {
        anchors.verticalCenter: parent.verticalCenter
        circle: true
        role: "primary"
        onClicked: {
            MusicPlayerState.togglePlaying(root.player.id);
        }
        TextPadding {
            // The play glyph looks off-center to the left, so nudge it optically.
            readonly property real nudge: root.player.isPlaying ? 0 : 2

            square: true
            padding: Spacing.md
            leftPadding: Spacing.md + nudge
            rightPadding: Spacing.md - nudge
            Typography {
                fontSize: FontSize.lg
                color: Colors.background0
                text: root.player.isPlaying ? "󰏤" : "󰐊"
            }
        }
    }

    IconButton {
        anchors.verticalCenter: parent.verticalCenter
        disabled: !root.player.canGoNext
        onClicked: {
            MusicPlayerState.skipNext(root.player.id);
        }
        glyph: "󰒭"
        fontSize: FontSize.lg
        padding: Spacing.md
    }
}
