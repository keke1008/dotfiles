import QtQuick
import Quickshell.Services.SystemTray

import qs.components
import qs.configs

Card {
    title: "System Tray"

    Column {
        width: parent.width
        spacing: Spacing.sm

        Repeater {
            model: SystemTray.items

            SystemTrayMenu {
                required property SystemTrayItem modelData

                menuItem: modelData
                width: parent.width
            }
        }
    }
}
