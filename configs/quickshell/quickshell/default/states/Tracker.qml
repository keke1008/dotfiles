import QtQuick

QtObject {
    id: root

    required property RefCounter refCounter

    Component.onCompleted: {
        root.refCounter.incrementRefCount();
    }

    Component.onDestruction: {
        root.refCounter.decrementRefCount();
    }
}
