import QtQuick
import Quickshell

import qs.components
import qs.configs
import qs.states

PanelWindow {
    id: root

    property real __padding: Spacing.md

    screen: ApplicationState.screen
    anchors {
        top: true
        bottom: true
        right: true
    }
    margins.right: ApplicationState.transientOverlayRightMargin
    implicitWidth: ApplicationState.drawerWidth
    exclusionMode: ExclusionMode.Normal
    mask: Region {
        width: root.width
        height: root.height

        Region {
            item: transientContent
            intersection: Intersection.Intersect
        }
    }

    color: "transparent"

    Rectangle {
        id: transientContent
        width: root.implicitWidth
        height: transientNotifications.height === 0 ? 0 : transientNotifications.height + root.__padding * 2
        bottomLeftRadius: Radius.xl
        color: Colors.background0

        NotificationList {
            id: transientNotifications
            width: parent.width - root.__padding * 2
            anchors.centerIn: parent
            model: NotificationState.transientNotifications
            onDismiss: notificationId => NotificationState.hideNotification(notificationId)
        }
    }
}
