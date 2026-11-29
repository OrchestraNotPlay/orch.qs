import QtQuick

// One readout:  CPU 12% 45°
// Label + load turn accent red above 70%. Temp (extra) stays neutral.
Row {
    id: root
    spacing: 6

    property string label: ""
    property int load: -1          // -1 = unavailable
    property int extra: -1         // optional second value (temperature)
    readonly property bool high: load > 70

    Text {
        text: root.label
        font.family: Theme.display
        font.pixelSize: 16
        font.letterSpacing: 1
        color: root.high ? Theme.accent : Theme.dim
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        text: root.load >= 0 ? root.load + "%" : "--"
        font.family: Theme.display
        font.pixelSize: 16
        color: root.high ? Theme.accent : Theme.fg
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        visible: root.extra >= 0
        text: root.extra + "°"
        font.family: Theme.display
        font.pixelSize: 16
        color: Theme.dim
        anchors.verticalCenter: parent.verticalCenter
    }
}
