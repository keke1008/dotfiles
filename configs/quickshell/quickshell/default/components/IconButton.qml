import QtQuick

import qs.components
import qs.configs

Button {
    id: root

    property string glyph
    property int fontSize: FontSize.md
    property bool square: true
    property bool selected: false
    property bool disabled: false

    property real padding: root.fontSize / 2
    property real horizontalPadding: root.padding
    property real verticalPadding: root.padding
    property real leftPadding: root.horizontalPadding
    property real rightPadding: root.horizontalPadding

    circle: true
    role: "tertiary"

    Typography {
        text: root.glyph
        fontSize: root.fontSize
        color: root.selected ? Colors.primary : root.disabled ? Colors.disabled : Colors.foreground0
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        width: root.square ? root.fontSize + root.leftPadding + root.rightPadding : implicitWidth
        height: root.fontSize + root.verticalPadding * 2
        leftPadding: root.leftPadding
        rightPadding: root.rightPadding
    }
}
