import QtQuick

import qs.components
import qs.configs
import qs.states

Card {
    title: "Player"
    visible: MusicPlayerState.players.values.length >= 1

    Tracker {
        refCounter: MusicPlayerState.refCounter
    }

    Column {
        width: parent.width
        spacing: Spacing.md

        Repeater {
            model: MusicPlayerState.players

            MusicPlayerControl {
                required property var modelData

                width: parent.width
                player: modelData
            }
        }
    }
}
