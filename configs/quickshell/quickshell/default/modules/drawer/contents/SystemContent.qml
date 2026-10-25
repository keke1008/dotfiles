import QtQuick
import QtQuick.Layouts

import qs.configs
import qs.modules.drawer.parts

ColumnLayout {
    spacing: Spacing.lg

    CpuCard {}
    MemoryCard {}
    BatteryCard {}
    IdleInhibitorCard {}
    SystemTrayCard {}
}
