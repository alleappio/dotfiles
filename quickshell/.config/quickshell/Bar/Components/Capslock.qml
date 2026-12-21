import qs.Services
import QtQuick
import qs.Theme

Rectangle {
    visible: CapsLockService.capsLock

    color: Theme.background

    implicitWidth: 15
    implicitHeight: 15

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
