import QtQuick
import QtQuick.Layouts

import qs.components
import qs.components.musicPlayerControl
import qs.configs
import qs.states

Column {
    id: root

    required property var player

    spacing: Spacing.sm

    RowLayout {
        width: parent.width
        spacing: Spacing.md

        TrackArtImage {
            Layout.alignment: Qt.AlignTop
            player: root.player
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignTop
            spacing: Spacing.sm

            Typography {
                Layout.fillWidth: true
                text: root.player.trackTitle
                fontSize: FontSize.md
                bold: true
                elide: Text.ElideRight
            }

            Typography {
                Layout.fillWidth: true
                text: root.player.trackArtist
                color: Colors.foreground1
                elide: Text.ElideRight
            }

            Typography {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.player.identity
                color: Colors.disabled
                elide: Text.ElideRight
            }
        }
    }

    SeekBar {
        width: parent.width
        player: root.player
    }

    TrackController {
        anchors.horizontalCenter: parent.horizontalCenter
        player: root.player
    }
}
