pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

Singleton {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property PwNode source: Pipewire.defaultAudioSource
    readonly property bool outputIsMuted: sink?.audio?.muted ?? false
    readonly property bool inputIsMuted: source?.audio?.muted ?? false
    property real volume: sink?.audio?.volume ?? 0
    property real inputVolume: source?.audio?.volume ?? 0
    readonly property int volumePercent: Math.round((root.volume ?? 0) * 100)
    readonly property int inputVolumePercent: Math.round((root.inputVolume ?? 0) * 100)

    PwObjectTracker {
        objects: [root.sink, root.source]
    }

    function increaseVolume(percent: int): void {
        root.sink.audio.volume = root.volumePercent != 100 ? root.volume + (percent / 100) : root.volume;
    }

    function decreaseVolume(percent: int): void {
        root.sink.audio.volume = root.volumePercent != 0 ? root.volume - (percent / 100) : root.volume;
    }

    function increaseInputVolume(percent: int): void {
        root.source.audio.volume = root.inputVolumePercent != 100 ? root.inputVolume + (percent / 100) : root.inputVolume;
    }

    function decreaseInputVolume(percent: int): void {
        root.source.audio.volume = root.inputVolumePercent != 0 ? root.inputVolume - (percent / 100) : root.inputVolume;
    }

    function mute(device: string): void {
        if (device === "output") {
            root.sink.audio.muted = !root.outputIsMuted;
        } else if (device === "input") {
            root.source.audio.muted = !root.inputIsMuted;
        }
    }

    function setVolume(percent: int, device: string): void {
        if (device === "output") {
            root.sink.audio.volume = percent / 100;
        } else if (device === "input") {
            root.source.audio.volume = percent / 100;
        }
    }
}
