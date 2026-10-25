import QtQuick

import qs.configs

Item {
    id: root

    default property alias data: content.data
    readonly property alias contentItem: content

    property real padding: Spacing.md
    property real horizontalPadding: root.padding
    property real verticalPadding: root.padding
    property real leftPadding: root.horizontalPadding
    property real rightPadding: root.horizontalPadding
    property real topPadding: root.verticalPadding
    property real bottomPadding: root.verticalPadding

    implicitWidth: content.implicitWidth + root.leftPadding + root.rightPadding
    implicitHeight: content.implicitHeight + root.topPadding + root.bottomPadding

    Item {
        id: content

        anchors {
            fill: parent
            leftMargin: root.leftPadding
            rightMargin: root.rightPadding
            topMargin: root.topPadding
            bottomMargin: root.bottomPadding
        }

        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
    }
}
