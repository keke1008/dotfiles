import QtQuick

import qs.components
import qs.configs

Button {
    id: root

    property string glyph
    property int fontSize: FontSize.md
    property real padding: root.fontSize / 2

    default property Component icon: TextPadding {
        square: true
        padding: root.padding
        Typography {
            text: root.glyph
            fontSize: root.fontSize
        }
    }
    property bool active: false
    property bool disabled: false

    property color __textColor: {
        if (root.active) {
            return Colors.primary;
        } else if (root.disabled) {
            return Colors.disabled;
        } else {
            return Colors.foreground0;
        }
    }

    circle: true
    role: "tertiary"

    Loader {
        id: loader

        sourceComponent: root.icon

        Binding {
            target: loader.item
            property: "color"
            value: root.__textColor
        }
    }
}
