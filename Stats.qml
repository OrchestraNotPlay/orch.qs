import Quickshell
import Quickshell.Io
import QtQuick

// CPU (load + temp), GPU (load), RAM (load). Polled every 2s via stats.sh.
Row {
    id: root
    spacing: 14

    property int cpu: -1
    property int temp: -1
    property int gpu: -1
    property int ram: -1

    Process {
        id: proc
        command: ["bash", Quickshell.shellPath("stats.sh")]
        stdout: StdioCollector {
            onStreamFinished: {
                const m = {};
                text.trim().split(/\s+/).forEach(kv => {
                    const p = kv.split("=");
                    m[p[0]] = parseInt(p[1]);   // "--" -> NaN
                });
                const v = x => isNaN(x) ? -1 : x;
                root.cpu  = v(m.cpu);
                root.temp = v(m.temp);
                root.gpu  = v(m.gpu);
                root.ram  = v(m.ram);
            }
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!proc.running) proc.running = true
    }

    // hairline divider after workspaces
    Rectangle {
        width: Theme.hairline
        height: 12
        color: Theme.line
        anchors.verticalCenter: parent.verticalCenter
    }

    Stat { label: "C"; load: root.cpu; extra: root.temp }
    Stat { label: "G"; load: root.gpu }
    Stat { label: "R"; load: root.ram }
}
