import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs

Rectangle {
    id: root

    property string title
    property alias trailing: trailingSlot.data
    default property alias content: body.data

    // Let the trailing items take the rest of the header when one of them fills (e.g. a slider).
    readonly property bool __trailingFills: trailingSlot.children.some(c => c.Layout.fillWidth)

    Layout.fillWidth: true
    implicitHeight: column.implicitHeight + Spacing.md * 2

    color: Colors.background1
    radius: Radius.md

    ColumnLayout {
        id: column

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: Spacing.md
        }
        spacing: Spacing.sm

        RowLayout {
            Layout.fillWidth: true
            visible: root.title !== ""
            spacing: Spacing.sm

            TextPadding {
                Layout.fillWidth: !root.__trailingFills
                Typography {
                    text: root.title
                    fontSize: FontSize.md
                }
            }

            RowLayout {
                id: trailingSlot
                Layout.fillWidth: root.__trailingFills
                spacing: Spacing.sm
            }
        }

        // The divider separates the header from the body, so it is hidden when the body is empty.
        HorizontalDivider {
            Layout.fillWidth: true
            visible: body.implicitHeight > 0
        }

        Item {
            id: body
            Layout.fillWidth: true
            Layout.leftMargin: Spacing.md
            Layout.rightMargin: Spacing.md
            implicitHeight: childrenRect.height
            // Decide by declared content, not height: hiding the body would collapse its positioners and keep the height at 0.
            visible: children.length > 0
        }
    }
}
