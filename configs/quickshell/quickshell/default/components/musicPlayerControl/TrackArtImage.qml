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
        Fallback {
            id: fallback
            width: root.width
            height: root.height

            fallback: Typography {
                text: "󰝚"
                fontSize: FontSize.lg
                color: Colors.foreground1
            }

            Image {
                id: image

                width: root.width
                height: root.height
                source: root.player.trackArtUrl
                fillMode: Image.PreserveAspectCrop

                Binding {
                    target: fallback
                    property: "isError"
                    value: root.player.trackArtUrl === "" || image.status === Image.Error
                }
            }
        }
    }
}
