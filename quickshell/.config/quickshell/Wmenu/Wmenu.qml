import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.Theme

PopupWindow {
    id: root

    required property var anchorWindow

    anchor.window: anchorWindow
    anchor.rect.x: (anchorWindow.width - width) / 2
    anchor.rect.y: anchorWindow.height + 8

    visible: false
    grabFocus: true
    color: "transparent"
    implicitWidth: 520
    implicitHeight: 430

    function launch(entry) {
        if (!entry)
            return;

        entry.execute();
        root.visible = false;
    }

    onVisibleChanged: {
        if (visible) {
            searchField.text = "";
            results.currentIndex = results.count > 0 ? 0 : -1;
            searchField.forceActiveFocus();
        }
    }

    ScriptModel {
        id: filteredApps

        values: {
            const query = searchField.text.trim().toLowerCase();
            return DesktopEntries.applications.values
                .filter(entry => {
                    if (query.length === 0)
                        return true;

                    const searchable = [
                        entry.name || "",
                        entry.genericName || "",
                        entry.comment || "",
                        (entry.keywords || []).join(" ")
                    ].join(" ").toLowerCase();
                    return searchable.includes(query);
                })
                .sort((a, b) => a.name.localeCompare(b.name));
        }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        border.color: Theme.primary
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10

            TextField {
                id: searchField

                Layout.fillWidth: true
                placeholderText: "Search applications..."
                color: Theme.foreground
                selectionColor: Theme.primary
                selectedTextColor: Theme.background
                font.family: Theme.fontFamily
                font.pixelSize: 16
                background: Rectangle {
                    color: Theme.background_alt
                    border.color: Theme.primary
                    border.width: 1
                }

                onTextChanged: results.currentIndex = results.count > 0 ? 0 : -1

                Keys.onPressed: event => {
                    if (event.key === Qt.Key_Escape) {
                        root.visible = false;
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Down) {
                        if (results.count > 0)
                            results.currentIndex = Math.min(results.currentIndex + 1, results.count - 1);
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Up) {
                        if (results.count > 0)
                            results.currentIndex = Math.max(results.currentIndex - 1, 0);
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                        if (results.currentIndex >= 0 && results.currentIndex < filteredApps.values.length)
                            root.launch(filteredApps.values[results.currentIndex]);
                        event.accepted = true;
                    }
                }
            }

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                ListView {
                    id: results

                    anchors.fill: parent
                    clip: true
                    model: filteredApps
                    spacing: 2

                    delegate: Rectangle {
                        required property var modelData
                        required property int index

                        width: results.width
                        height: 44
                        color: index === results.currentIndex ? Theme.background_alt : "transparent"

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 0

                            Text {
                                Layout.fillWidth: true
                                text: modelData.name
                                color: Theme.foreground
                                elide: Text.ElideRight
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                            }

                            Text {
                                Layout.fillWidth: true
                                text: modelData.genericName || modelData.comment || ""
                                color: Theme.gray
                                elide: Text.ElideRight
                                font.family: Theme.fontFamily
                                font.pixelSize: 11
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: results.currentIndex = index
                            onClicked: root.launch(modelData)
                        }
                    }
                }

                Text {
                    anchors.centerIn: results.parent
                    visible: results.count === 0
                    text: "No applications found"
                    color: Theme.gray
                    font.family: Theme.fontFamily
                    font.pixelSize: 14
                }
            }
        }
    }
}
