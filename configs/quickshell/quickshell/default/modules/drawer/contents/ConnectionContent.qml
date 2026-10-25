import QtQuick

import qs.components
import qs.configs
import qs.states
import qs.modules.drawer.parts

Column {
    id: root
    spacing: Spacing.lg

    WifiCard {}
    BluetoothCard {}
}
