import QtQuick

import qs.components
import qs.configs

Column {
    id: root

    required property var model

    signal dismiss(var notificationId)

    spacing: Spacing.md

    add: Transition {
        NumberAnimation {
            properties: "x"
            from: root.width
            duration: AnimationDuration.slow
            easing.type: Easing.InOutQuad
        }
    }

    move: Transition {
        NumberAnimation {
            property: "y"
            duration: AnimationDuration.fast
            easing.type: Easing.Linear
        }
    }

    Repeater {
        model: root.model

        NotificationToast {
            required property var modelData

            notification: modelData
            onDismiss: {
                root.dismiss(modelData.id);
            }
        }
    }
}
