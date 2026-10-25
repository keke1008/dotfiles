import QtQuick

import qs.configs
import qs.components
import qs.states

Item {
    id: root

    implicitHeight: childrenRect.height

    Row {
        spacing: Spacing.sm

        IconButton {
            onClicked: {
                ApplicationState.hideDrawer();
            }

            glyph: ""
        }

        IconButton {
            selected: ApplicationState.pinDrawer
            onClicked: {
                ApplicationState.pinDrawer = !ApplicationState.pinDrawer;
            }

            glyph: "󰡎"
        }
    }

    Row {
        anchors.right: root.right
        spacing: Spacing.sm

        Repeater {
            model: [
                {
                    content: "notification",
                    icon: NotificationState.persistentNotifications.count >= 1 ? "󱥁" : "󰍥"
                },
                {
                    content: "system",
                    icon: ""
                },
                {
                    content: "connection",
                    icon: "󱘖"
                },
                {
                    content: "audio",
                    icon: "󰝚"
                }
            ]

            IconButton {
                required property var modelData

                selected: modelData.content === ApplicationState.drawerContent
                onClicked: {
                    ApplicationState.drawerContent = modelData.content;
                }

                glyph: modelData.icon
            }
        }
    }
}
