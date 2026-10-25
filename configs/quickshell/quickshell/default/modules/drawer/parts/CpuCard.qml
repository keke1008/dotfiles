import QtQuick

import qs.components
import qs.configs
import qs.states

Card {
    id: root
    width: parent.width

    Tracker {
        refCounter: CpuState.refCounter
    }

    Column {
        width: parent.width
        spacing: Spacing.sm

        Item {
            width: parent.width
            height: childrenRect.height

            TextPadding {
                Typography {
                    text: "CPU"
                    fontSize: FontSize.md
                }
            }

            TextPadding {
                anchors.right: parent.right

                Typography {
                    text: Math.ceil(CpuState.cpuUsage * 100) + "%"
                }
            }
        }

        HorizontalDivider {}

        Padding {
            width: parent.width
            padding: Spacing.md

            Grid {
                id: grid

                readonly property real cellSize: 32
                readonly property real cellBorderWidth: 1
                readonly property real minSpacing: 6

                columns: {
                    const totalCellWidth = cellSize + cellBorderWidth * 2;
                    return Math.floor((parent.width + minSpacing) / (totalCellWidth + minSpacing));
                }
                rowSpacing: {
                    const totalCellWidth = cellSize + cellBorderWidth * 2;
                    return (parent.width - columns * totalCellWidth) / (columns - 1);
                }
                columnSpacing: rowSpacing

                Repeater {
                    model: CpuState.cpuUsages

                    Rectangle {
                        id: cell

                        required property var modelData

                        width: grid.cellSize + grid.cellBorderWidth * 2
                        height: grid.cellSize + grid.cellBorderWidth * 2

                        border.width: grid.cellBorderWidth
                        border.color: Colors.border
                        radius: Radius.sm + grid.cellBorderWidth

                        color: Colors.background1

                        Rectangle {
                            width: grid.cellSize
                            height: grid.cellSize * Math.min(modelData.usage, 1)
                            anchors {
                                bottom: parent.bottom
                                bottomMargin: grid.cellBorderWidth
                                horizontalCenter: parent.horizontalCenter
                            }
                            radius: Radius.sm

                            color: Colors.forUsage(modelData.usage)

                            Behavior on height {
                                NumberAnimation {
                                    duration: AnimationDuration.normal
                                    easing.type: Easing.InOutQuad
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
