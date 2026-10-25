import QtQuick

import qs.components
import qs.configs

// Pads a single text item by half its font size. `square` sizes the box to the font size so icons line up.
Padding {
    id: root

    property bool square: false

    readonly property Item __text: root.contentItem.children[0] ?? null
    readonly property real __fontSize: root.__text?.font?.pixelSize ?? FontSize.md

    padding: root.__fontSize / 2
    implicitWidth: (root.square ? root.__fontSize : root.__text?.implicitWidth ?? 0) + root.leftPadding + root.rightPadding
    implicitHeight: root.__fontSize + root.topPadding + root.bottomPadding

    // Center square icons; keep other text left-aligned so a stretched box does not move it.
    Binding {
        target: root.__text
        property: "x"
        value: root.square ? (root.contentItem.width - root.__text.width) / 2 : 0
        when: root.__text !== null
    }

    Binding {
        target: root.__text
        property: "y"
        value: (root.contentItem.height - root.__text.height) / 2
        when: root.__text !== null
    }
}
