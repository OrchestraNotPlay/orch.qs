import Quickshell
import Quickshell.Hyprland
import QtQuick

// Fixed 5 workspaces: 01 02 03 04 05
// active = white + red marker, occupied = white, empty = dim
Row {
    id: root
    property var screen
    readonly property var monitor: Hyprland.monitorFor(screen)
    readonly property int activeId: monitor?.activeWorkspace?.id ?? 1

    spacing: 6

    Repeater {
        model: 5

        Item {
            id: cell
            required property int index
            readonly property int wsId: index + 1
            readonly property bool active: root.activeId === wsId
            readonly property bool occupied:
                Hyprland.workspaces.values.some(w => w.id === wsId)

            width: label.implicitWidth + 10
            height: Theme.barHeight

            // red tick above the active workspace
            Rectangle {
                visible: cell.active
                width: parent.width - 6
                height: 2
                color: Theme.accent
                anchors { top: parent.top; horizontalCenter: parent.horizontalCenter }
            }

            Text {
                id: label
                anchors.centerIn: parent
                text: String(cell.wsId).padStart(2, "0")
                font.family: Theme.display
                font.pixelSize: 16
                color: cell.active ? Theme.fg
                     : cell.occupied ? Theme.fg
                     : Theme.dim
                opacity: cell.active || cell.occupied ? 1.0 : 0.8
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch("workspace " + cell.wsId)
            }
        }
    }
}
