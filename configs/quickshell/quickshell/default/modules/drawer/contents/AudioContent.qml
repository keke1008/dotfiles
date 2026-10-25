import QtQuick
import QtQuick.Layouts

import qs.components
import qs.configs
import qs.states
import qs.modules.drawer.parts

ColumnLayout {
    spacing: Spacing.lg

    MusicPlayerCard {}

    AudioDeviceCard {
        title: "Sink"
        device: AudioState.defaultSink
        devices: AudioState.sinks
        glyph: Icons.sink
        maxVolume: 40
        onSelectDevice: nodeId => AudioState.setDefaultSink(nodeId)
    }

    AudioDeviceCard {
        title: "Source"
        device: AudioState.defaultSource
        devices: AudioState.sources
        glyph: Icons.source
        onSelectDevice: nodeId => AudioState.setDefaultSource(nodeId)
    }
}
