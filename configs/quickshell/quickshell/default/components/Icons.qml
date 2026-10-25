pragma Singleton

import Quickshell

import qs.states

Singleton {
    id: root

    // Status icons shared by the bar and the drawer cards so both show the same glyph.
    readonly property string wifi: WifiState.enabled ? root.phased(["󰤯", "󰤟", "󰤢", "󰤥", "󰤨"], WifiState.connectedNetwork?.strength ?? 0) : "󰤮"
    readonly property string bluetooth: BluetoothState.enabled ? "󰂯" : "󰂲"
    readonly property string sink: root.__volume(AudioState.defaultSink, "󰖁", "󰕾")
    readonly property string source: root.__volume(AudioState.defaultSource, "󰍭", "󰍬")

    function __volume(device, muted, unmuted) {
        return !device || device.muted || device.volume <= 0 ? muted : unmuted;
    }

    // Pick the icon for `value`: the first/last icons cover min/max and the rest split the range evenly.
    function phased(icons, value, min = 0, max = 1) {
        if (icons.length === 0) {
            throw new Error("icons is empty array");
        }
        if (icons.length === 1 || value <= min) {
            return icons[0];
        } else if (value >= max || icons.length === 2) {
            return icons[icons.length - 1];
        }

        const middleIcons = icons.slice(1, -1);
        const normalizedValue = (value - min) / (max - min);
        return middleIcons[Math.round(normalizedValue * (middleIcons.length - 1))];
    }
}
