import QtQuick

import qs.components
import qs.configs

RoundedEffect {
    id: root

    required property var notification

    property int __iconSize: 32

    width: root.__iconSize
    height: root.__iconSize

    FallbackImage {
        width: root.__iconSize
        height: root.__iconSize
        source: root.notification.appIcon

        fallback: MaterialSymbolsIcon {
            fontSize: root.__iconSize
            name: "info"
        }
    }
}
