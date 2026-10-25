import QtQuick

import qs.configs

Text {
    id: root


    color: Colors.foreground0
    font.family: "monospace"
    textFormat: Text.PlainText

    property int fontSize: FontSize.sm
    property bool bold: false

    font.pixelSize: root.fontSize
    font.bold: root.bold
}
