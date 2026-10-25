import QtQuick

import qs.configs

Item {
    id: root

    property alias source: image.source
    readonly property bool isError: image.source.toString() === "" || image.status === Image.Error

    property Component fallback: MaterialSymbolsIcon {
        name: "broken_image"
        fontSize: FontSize.lg
    }

    Image {
        id: image
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        visible: !root.isError
    }

    Loader {
        anchors.centerIn: root
        active: root.isError
        sourceComponent: root.fallback
    }
}
