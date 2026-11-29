import Quickshell
import QtQuick

// Format: HH:MM / DD|MM   (colon blinks red, like a status LED)
Row {
    id: root
    spacing: 0

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    component Part: Text {
        font.family: Theme.display
        font.pixelSize: 16
        color: Theme.fg
    }

    Part { text: Qt.formatDateTime(clock.date, "HH") }
    Part {
        text: ":"
        color: Theme.accent
    }
    Part { text: Qt.formatDateTime(clock.date, "mm") }
    Part { text: ":"; color: Theme.accent }
    Part { text: Qt.formatDateTime(clock.date, "ss")}

    Part { text: " / "; color: Theme.dim }

    Part { text: Qt.formatDateTime(clock.date, "dd") }
    Part { text: "*"; color: Theme.dim }
    Part { text: Qt.formatDateTime(clock.date, "MM") }
}
