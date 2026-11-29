import Quickshell.Services.UPower
import QtQuick

// Battery readout: "87%"  (turns accent red at 20% and below)
// Hidden automatically on machines without a battery.
Row {
    id: root
    spacing: 12

    readonly property var dev: UPower.displayDevice
    readonly property bool present: dev !== null && dev.ready && dev.isPresent
    // Quickshell reports percentage as 0.0 - 1.0
    readonly property int percent: Math.round((dev ? dev.percentage : 0) * 100)
    readonly property bool low: percent <= 20
    readonly property bool charging:
      dev !== null && dev.state === UPowerDeviceState.Charging

    visible: present

    // hairline divider between clock and battery
    Rectangle {
        width: Theme.hairline
        height: 12
        color: Theme.line
        anchors.verticalCenter: parent.verticalCenter
    }

    Rectangle {
        visible: root.charging
        width: 5
        height: 5
        color: Theme.accent
        anchors.verticalCenter: parent.verticalCenter

        SequentialAnimation on opacity {
            running: root.charging
            loops: Animation.Infinite
            NumberAnimation { to: 0.2; duration: 900 }
            NumberAnimation { to: 1.0; duration: 900 }
        }
    }

    Text {
        text: root.percent + "%"
        font.family: Theme.display
        font.pixelSize: 16
        color: root.low ? Theme.accent : Theme.fg
    }
}
