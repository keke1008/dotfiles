import QtQuick

import qs.components
import qs.configs

PhasedIcon {
    id: root

    property alias value: root.value
    property bool charging: false
    property real warningThreshold: 0.2
    property real criticalThreshold: 0.1

    icons: {
        if (charging) {
            return ["󰂄"];
        } else {
            return ["󰂃", "󰂃", "󰁻", "󰁼", "󰁽", "󰁿", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"];
        }
    }
    color: {
        if (charging) {
            return Colors.primary;
        } else if (criticalThreshold && value <= criticalThreshold) {
            return Colors.error;
        } else if (warningThreshold && value <= warningThreshold) {
            return Colors.warning;
        } else {
            return Colors.foreground0;
        }
    }
}
