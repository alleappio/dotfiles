import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.Bar.Components
import qs.Notification
import qs.Theme
import qs.QuickInfo
import qs.Wmenu

PanelWindow {
    id: barWindow
    WlrLayershell.layer: WlrLayer.Top

    required property var modelData
    screen: modelData

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: 22
    color: Theme.background

    Calendar {
        id: globalCalendar
        parentWindow: barWindow
    }

    Notification {
        id: notificationPopup
        parentWindow: barWindow
    }

    QuickInfo {
        id: quickInfo
        parentWindow: barWindow
    }

    Wmenu {
        id: wmenu
        anchorWindow: barWindow
    }

    RowLayout {

        anchors.fill: parent
        anchors.leftMargin: 0
        anchors.rightMargin: 0

        RowLayout {
            spacing: 10
            SwayWorkspaces{}
        }
        Spacer {}
        // RowLayout {
        //     anchors.centerIn: parent
        // }
        // Spacer {}
        RowLayout {
            spacing: 5
            // SysTray {}
            // Cpu {}
            // Ram {}
            // PowerProfile {}
            // QuickInfoButton {
            //     onInfoClicked: globalPos => {
            //         if (quickInfo.visible) {
            //             quickInfo.visible = false;
            //         } else {
            //             quickInfo.visible = true;
            //         }
            //     }
            // }
            Vpn {}
            Capslock {}
            Network {}
            Separator{}
            Volume {}
            Separator{}
            Brightness {}
            Separator{}
            Battery {}
            Separator{}
            Clock {
                onClockClicked: globalPos => {
                    if (globalCalendar.visible) {
                        globalCalendar.visible = false;
                    } else {
                        globalCalendar.visible = true;
                    }
                }
            }
        }
    }
}
