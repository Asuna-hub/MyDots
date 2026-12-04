import Quickshell
import QtQuick

ShellRoot{
    PanelWindow{
        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 30
        color: "#1e1e2e"
        Text {
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "hh:mm")
        color: "#cdd6f4"
        
        font {
            family: "Iosevka Mono Nerd"
            letterSpacing: -1
            pixelSize: 15
            weight: 600
        }
        }
    }
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}