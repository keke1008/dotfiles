import QtQuick

import qs.components
import qs.configs

ClickableArea {
    id: root

    default property alias content: content.data
    property string role: "primary"

    property bool circle: false

    implicitWidth: content.implicitWidth
    implicitHeight: content.implicitHeight

    radius: root.circle ? root.implicitWidth / 2 : Radius.md
    border.color: Colors.border
    border.width: role === "secondary" ? 1 : 0

    colors: {
        const map = {
            primary: Colors.primary,
            secondary: Colors.background1,
            tertiary: "transparent"
        };
        return {
            normal: map[role]
        };
    }

    Item {
        id: content
        anchors.centerIn: parent
        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
    }
}
