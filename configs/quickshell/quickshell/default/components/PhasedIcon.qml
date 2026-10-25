import QtQuick

import qs.components

Typography {
    required property list<string> icons
    required property real value
    property real min: 0
    property real max: 1

    text: Icons.phased(icons, value, min, max)
}
