pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    readonly property ListModel transientNotifications: transientNotificationsModel
    readonly property ListModel persistentNotifications: persistentNotificationsModel

    function __upsert(model, notification) {
        for (let i = 0; i < model.count; i++) {
            if (model.get(i).id === notification.id) {
                model.set(i, notification);
                return;
            }
        }
        model.insert(0, notification);
    }

    function __indexOf(model, notificationId) {
        for (let i = 0; i < model.count; i++) {
            if (model.get(i).id === notificationId) {
                return i;
            }
        }
        return -1;
    }

    function __remove(model, notificationId) {
        const index = root.__indexOf(model, notificationId);
        if (index !== -1) {
            model.remove(index);
        }
    }

    function __hideToastAt(index) {
        const toast = transientNotificationsModel.get(index);
        const notificationId = toast.id;
        const isTransient = toast.transient;
        transientNotificationsModel.remove(index);

        // Transient notifications are not kept in history, so stop tracking them once the toast is gone.
        if (isTransient) {
            root.__findTracked(notificationId)?.expire();
        }
    }

    ListModel {
        id: transientNotificationsModel

        property bool shouldRunCleanupTimer: {
            for (let i = 0; i < transientNotificationsModel.count; i++) {
                if (transientNotificationsModel.get(i).expireAtMs !== Infinity) {
                    return true;
                }
            }
            return false;
        }

        function __onCleanupExpiredNotifications() {
            const now = Date.now();
            for (let i = transientNotificationsModel.count - 1; i >= 0; i--) {
                if (transientNotificationsModel.get(i).expireAtMs <= now) {
                    root.__hideToastAt(i);
                }
            }
        }
    }

    Timer {
        id: transientNotificationCleanupTimer
        interval: 1000
        repeat: true
        running: transientNotificationsModel.shouldRunCleanupTimer
        onTriggered: transientNotificationsModel.__onCleanupExpiredNotifications()
    }

    ListModel {
        id: persistentNotificationsModel
    }

    NotificationServer {
        id: notificationServer

        imageSupported: true
        bodyHyperlinksSupported: true
        bodyMarkupSupported: true
        actionsSupported: true
        persistenceSupported: true

        onNotification: function (n) {
            n.tracked = true;
            n.closed.connect(() => {
                root.__remove(transientNotificationsModel, n.id);
                root.__remove(persistentNotificationsModel, n.id);
            });

            const dto = root.__toDto(n, Date.now());
            root.__upsert(transientNotificationsModel, dto);
            if (!n.transient) {
                root.__upsert(persistentNotificationsModel, dto);
            }
        }
    }

    function __findTracked(notificationId) {
        const notification = notificationServer.trackedNotifications.values.find(n => n.id === notificationId);
        if (notification === undefined) {
            console.warn(`Notification with ID ${notificationId} not found.`);
        }
        return notification;
    }

    function invokeAction(notificationId, actionIdentifier) {
        const notification = root.__findTracked(notificationId);
        if (notification === undefined) {
            return;
        }

        const action = notification.actions.find(a => a.identifier === actionIdentifier);
        if (action === undefined) {
            console.warn(`Action with identifier ${actionIdentifier} not found in notification ${notificationId}.`);
            return;
        }

        action.invoke();
    }

    function hideNotification(notificationId) {
        const index = root.__indexOf(transientNotificationsModel, notificationId);
        if (index !== -1) {
            root.__hideToastAt(index);
        }
    }

    function dismissNotification(notificationId) {
        root.__findTracked(notificationId)?.dismiss();
    }

    function clearAllNotifications() {
        const notifications = notificationServer.trackedNotifications.values;
        for (let i = notifications.length - 1; i >= 0; i--) {
            notifications[i].dismiss();
        }
    }

    function __toActionDto(n, a) {
        return {
            valid: true,
            notificationId: n.id,
            identifier: a.identifier,
            text: a.text
        };
    }

    // Notifications may send a theme icon name instead of a path or URL.
    function __iconSource(icon) {
        if (icon === "" || icon.startsWith("/") || icon.includes("://")) {
            return icon;
        }
        return Quickshell.iconPath(icon, true);
    }

    function __toDto(n, sentAtMs) {
        const TIMEOUT_MS = 5000;
        const expireAtMs = n.urgency === NotificationUrgency.Critical ? Infinity : sentAtMs + TIMEOUT_MS;

        const rawDefaultAction = n.actions.filter(a => a.identifier === "default")[0];
        const defaultAction = rawDefaultAction ? root.__toActionDto(n, rawDefaultAction) : {};

        return {
            id: n.id,
            // The image hint takes priority over the app icon, as in the notification spec.
            icon: n.image || root.__iconSource(n.appIcon),
            appName: n.appName,
            summary: n.summary,
            body: n.body,
            expireAtMs: expireAtMs,
            transient: n.transient,
            actions: n.actions.filter(a => a.identifier !== "default").map(a => root.__toActionDto(n, a)),
            defaultAction: defaultAction
        };
    }
}
