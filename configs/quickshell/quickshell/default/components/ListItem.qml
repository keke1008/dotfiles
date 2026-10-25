import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs

// A clickable list row: a status marker (selected dot or busy spinner), a label and optional trailing items.
ClickableArea {
    id: root

    property string label
    property bool selected: false
    property bool busy: false
    default property alias trailing: trailingSlot.data

    Layout.fillWidth: true
    implicitHeight: row.implicitHeight
    radius: Radius.md

    RowLayout {
        id: row
        width: parent.width
        spacing: Spacing.sm

        TextPadding {
            square: true
            visible: !root.busy
            Typography {
                text: root.selected ? "" : ""
                color: Colors.primary
            }
        }

        TextPadding {
            square: true
            visible: root.busy
            ProgressIcon {}
        }

        TextPadding {
            Layout.fillWidth: true
            Typography {
                text: root.label
                color: root.active ? Colors.foreground0 : Colors.disabled
            }
        }

        RowLayout {
            id: trailingSlot
            spacing: 0
        }
    }
}
