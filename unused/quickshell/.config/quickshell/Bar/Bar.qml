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

    RowLayout {

        anchors.fill: parent
        anchors.leftMargin: 0
        anchors.rightMargin: 0

        RowLayout {
            spacing: 10
            // Logo {}
            // MangoWorkspaces {
            //     monitorName: barWindow.screen.name
            // }
            SwayWorkspaces{}
        }
        // MangoCurrentLayout {
        //     monitorName: barWindow.screen.name
        // }
        Spacer {}
        RowLayout {
            anchors.centerIn: parent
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
        Spacer {}
        RowLayout {
            spacing: 20
            // SysTray {}
            // Cpu {}
            // Ram {}
            // PowerProfile {}
            QuickInfoButton {
                onInfoClicked: globalPos => {
                    if (quickInfo.visible) {
                        quickInfo.visible = false;
                    } else {
                        quickInfo.visible = true;
                    }
                }
            }
            Vpn {}
            Capslock {}
            Network {}
            Volume {}
            Brightness {}
            Battery {}
            PowermenuButton {}
        }
    }
}
