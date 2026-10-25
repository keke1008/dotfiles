import QtQuick

import qs.components
import qs.configs
import qs.states

Column {
    spacing: Spacing.lg
    width: parent.width

    Button {
        width: parent.width
        role: "secondary"
        onClicked: {
            NotificationState.clearAllNotifications();
        }

        TextPadding {
            Typography {
                text: "Clear"
            }
        }
    }

    NotificationList {
        width: parent.width
        model: NotificationState.persistentNotifications
        onDismiss: notificationId => NotificationState.dismissNotification(notificationId)
    }
}
