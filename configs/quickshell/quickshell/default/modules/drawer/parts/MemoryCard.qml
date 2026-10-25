import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states

Card {
    title: "Memory"
    trailing: TextPadding {
        Typography {
            text: `${MemoryState.usedGiB.toFixed(2)} / ${MemoryState.totalGiB.toFixed(2)} GiB`
        }
    }

    Tracker {
        refCounter: MemoryState.refCounter
    }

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
