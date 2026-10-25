import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    id: root
    width: parent.width

    Tracker {
        refCounter: MemoryState.refCounter
    }

    Column {
        width: parent.width
        spacing: Spacing.sm

        Item {
            width: parent.width
            height: childrenRect.height

            TextPadding {
                Typography {
                    text: "Memory"
                    fontSize: FontSize.md
                }
            }

            TextPadding {
                anchors.right: parent.right

                Typography {
                    text: `${MemoryState.usedGiB.toFixed(2)} / ${MemoryState.totalGiB.toFixed(2)} GiB`
                }
            }
        }

        HorizontalDivider {}

        Padding {
            width: parent.width

            RowLayout {
                width: parent.width
                spacing: Spacing.lg

                Typography {
                    text: `${(MemoryState.usage * 100).toFixed(1)}%`
                }

                Meter {
                    value: MemoryState.usage
                    fillColor: Colors.forUsage(MemoryState.usage)
                }
            }
        }
    }
}
