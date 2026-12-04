import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import "lib" as Lib
import "bars" as Bars
import "dock" as Dock
import "desktop" as Desktop
import "hub" as SystemHub
ShellRoot{
    Loader {
        active: true
        sourceComponent: Lib.WifiMenu {
            standalone: false
            visible: Lib.Overlays.wifiOpen
            onCloseRequested: Lib.Overlays.wifiOpen = false
        }
    }
    PanelWindow{
        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 25
        color: "#1e1e2e"
        Text {
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "hh:mm")
        color: "#cdd6f4"
        
        font {
            family: "JetBrains Mono"
            letterSpacing: -1
            pixelSize: 13
            weight: 600
        }
        }
    }
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}