import QtQuick

import qs.components
import qs.states

Card {
    title: "Idle Inhibitor"
    trailing: IconButton {
        disabled: !IdleInhibitorState.enabled
        onClicked: IdleInhibitorState.toggleEnabled()

        glyph: IdleInhibitorState.enabled ? "󰈈" : "󰒲"
    }
}
