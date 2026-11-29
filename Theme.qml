pragma Singleton
import QtQuick
import Quickshell

// Nothing(R) x NASA-punk: monochrome, one red accent, dot-matrix display
// type for readouts, hairlines, zero rounding.
Singleton {
    // palette
    readonly property color bg:      "#000000"
    readonly property color fg:      "#F2F2F2"
    readonly property color dim:     "#4A4A4A"
    readonly property color line:    "#262626"
    readonly property color accent:  "#D71921"   // Nothing red

    // type  (install "Doto" for the dot-matrix look; falls back to mono)
    readonly property string display: "Doto"
    readonly property string mono:    "JetBrains Mono"

    // geometry
    readonly property int barHeight: 32
    readonly property int margin:    14
    readonly property int hairline:  1
}
