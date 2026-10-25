pragma Singleton
import QtQuick
import Quickshell

Singleton {
    id: root

    readonly property color background0: "#15161B"
    readonly property color background1: "#1F2029"
    readonly property color background2: "#3C3E4F"

    readonly property color foreground0: "#c8d0e8"
    readonly property color foreground1: "#a8afc3"

    readonly property color primary: "#5b9cf6"

    readonly property color disabled: "#6b7394"
    readonly property color info: "#5b9cf6"
    readonly property color error: "#E65C5C"
    readonly property color warning: "#E6A15C"

    readonly property color border: "#6b7394"

    function forUsage(ratio: real): color {
        if (ratio < 0.5) {
            return root.info;
        } else if (ratio < 0.8) {
            return root.warning;
        } else {
            return root.error;
        }
    }
}
