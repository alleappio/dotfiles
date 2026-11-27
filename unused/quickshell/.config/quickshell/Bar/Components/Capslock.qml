import qs.Services
import QtQuick
import qs.Theme

Rectangle {
    visible: CapsLockService.capsLock

    color: Theme.background

    implicitWidth: 24
    implicitHeight: 24

    Text {
        id: icon

        anchors.centerIn: parent

        text: String.fromCodePoint(0xE672)
        color: Theme.foreground

        renderType: Theme.textRenderType

        font {
            family: Theme.fontFamily
            pixelSize: 15
        }
    }
}
