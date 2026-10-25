import QtQuick

import qs.components
import qs.configs

Item {
    id: root

    required property var player

    width: 72
    height: this.width

    Rectangle {
        anchors.fill: parent
        radius: Radius.md
        color: Colors.background2
    }

    RoundedEffect {
        FallbackImage {
            width: root.width
            height: root.height
            source: root.player.trackArtUrl

            fallback: Typography {
                text: "󰝚"
                fontSize: FontSize.lg
                color: Colors.foreground1
            }
        }
    }
}
