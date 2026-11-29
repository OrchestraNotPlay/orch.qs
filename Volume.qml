import Quickshell.Services.Pipewire
import QtQuick

// Volume of the default output device: "VOL 42%"
// Muted (e.g. via keyboard media key): "VOL M" with M in accent red.
Row {
    id: root
    spacing: 6

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: sink ? sink.audio : null
    readonly property bool muted: audio ? audio.muted : false
    readonly property int percent: Math.round((audio ? audio.volume : 0) * 100)

    visible: audio !== null

    // keeps the sink's volume/mute properties live
    PwObjectTracker { objects: [root.sink] }

    Text {
        text: "V"
        font.family: Theme.display
        font.pixelSize: 16
        font.letterSpacing: 1
        color: root.muted ? Theme.accent : Theme.dim
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        text: root.muted ? "M" : root.percent + "%"
        font.family: Theme.display
        font.pixelSize: 16
        color: root.muted ? Theme.accent : Theme.fg
        anchors.verticalCenter: parent.verticalCenter
    }

    // hairline divider between volume and clock
    Item { width: 6; height: 1 }
    Rectangle {
        width: Theme.hairline
        height: 12
        color: Theme.line
        anchors.verticalCenter: parent.verticalCenter
    }
}
