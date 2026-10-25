import QtQuick

import qs.configs

Item {
    id: root

    required property real size
    property alias source: image.source
    readonly property bool isError: image.source.toString() === "" || image.status === Image.Error

    property Component fallback: MaterialSymbolsIcon {
        name: "broken_image"
        fontSize: FontSize.lg
    }

    implicitWidth: root.size
    implicitHeight: root.size

    Image {
        id: image
        anchors.fill: parent
        sourceSize: Qt.size(root.size, root.size)
        fillMode: Image.PreserveAspectCrop
        visible: !root.isError
    }

    Loader {
        anchors.centerIn: root
        active: root.isError
        sourceComponent: root.fallback
    }
}
