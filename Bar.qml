import Quickshell
import QtQuick

PanelWindow {
    id: bar

    anchors { top: true; left: true; right: true }
    implicitHeight: Theme.barHeight
    color: Theme.bg
    // reserves space so windows don't overlap the bar
    exclusiveZone: Theme.barHeight

    // hairline under the bar
    Rectangle {
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
        height: Theme.hairline
        color: Theme.line
    }

    // left side: workspaces, then stats to their right
    Row {
        spacing: 14
        anchors {
            left: parent.left
            leftMargin: Theme.margin
            verticalCenter: parent.verticalCenter
        }

        Workspaces { screen: bar.screen }
        Stats { anchors.verticalCenter: parent.verticalCenter}
    }

    // right side: clock, then battery to its right
    Row {
        spacing: 12
        anchors {
            right: parent.right
            rightMargin: Theme.margin
            verticalCenter: parent.verticalCenter
        }
        

        Volume {}
        Clock {}
        Battery {}
    }
}
