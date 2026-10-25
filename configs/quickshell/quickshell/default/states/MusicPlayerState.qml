pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Mpris

Singleton {
    id: root

    readonly property RefCounter refCounter: RefCounter {}

    readonly property var players: ScriptModel {
        objectProp: "id"
        values: {
            return trackers.instances.map(t => {
                const p = t.modelData;
                const hasLength = t.length > 0;
                return {
                    // uniqueId identifies the current track, not the player, so use the bus name.
                    id: p.dbusName,
                    identity: p.identity ?? "",
                    position: hasLength ? Math.min(p.position, t.length) : p.position,
                    length: t.length,
                    hasLength: hasLength,
                    isPlaying: p.isPlaying,
                    canSeek: p.canSeek && p.positionSupported,
                    canGoNext: p.canGoNext,
                    canGoPrevious: p.canGoPrevious,
                    trackTitle: p.trackTitle || "Unknown Title",
                    trackArtist: p.trackArtist || "Unknown Artist",
                    trackArtUrl: p.trackArtUrl
                };
            }).sort((pa, pb) => pa.id.localeCompare(pb.id));
        }
    }

    // Some players (e.g. Firefox) drop mpris:length from the metadata after a seek,
    // so keep the last known length for each player until the track changes.
    Variants {
        id: trackers
        model: Mpris.players.values

        QtObject {
            required property var modelData

            property real length: 0
            property string __trackKey: ""

            readonly property var __track: ({
                    key: `${modelData.trackTitle}\n${modelData.trackArtist}`,
                    length: modelData.lengthSupported && modelData.length > 0 ? modelData.length : 0
                })

            function __update() {
                if (__track.key !== __trackKey) {
                    __trackKey = __track.key;
                    length = __track.length;
                } else if (__track.length > 0) {
                    length = __track.length;
                }
            }

            on__TrackChanged: __update()
            Component.onCompleted: __update()
        }
    }

    // MprisPlayer.position is computed on read and does not emit change
    // notifications while playing, so poke it periodically.
    Timer {
        interval: 1000
        repeat: true
        triggeredOnStart: true
        running: root.refCounter.active && Mpris.players.values.some(p => p.isPlaying)

        onTriggered: {
            Mpris.players.values.filter(p => p.isPlaying).forEach(p => p.positionChanged());
        }
    }

    function __getPlayer(id) {
        const player = Mpris.players.values.find(p => p.dbusName === id);
        if (player === undefined) {
            console.warn(`Mpris player ${id} does not exist`);
            return;
        }

        return player;
    }

    function togglePlaying(id) {
        const player = root.__getPlayer(id);
        player?.canTogglePlaying && player.togglePlaying();
    }

    function skipNext(id) {
        const player = root.__getPlayer(id);
        player?.canGoNext && player.next();
    }

    function skipPrevious(id) {
        const player = root.__getPlayer(id);
        player?.canGoPrevious && player.previous();
    }

    function setPosition(id, position) {
        const player = root.__getPlayer(id);
        if (player?.canSeek && player.positionSupported) {
            player.position = position;
        }
    }

    function formatTime(seconds) {
        const total = Math.max(0, Math.floor(seconds));
        const hour = Math.floor(total / 3600);
        const minute = Math.floor(total / 60) % 60;
        const second = total % 60;
        const pad = val => val.toString().padStart(2, '0');
        return hour > 0 ? `${hour}:${pad(minute)}:${pad(second)}` : `${minute}:${pad(second)}`;
    }
}
