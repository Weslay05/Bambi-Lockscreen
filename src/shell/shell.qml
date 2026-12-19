import QtQuick 2.15

Rectangle {
    implicitWidth: 640
    implicitHeight: 480
    color: "black"

    Timer {
        interval: 1000
        running: true
        repeat: false
        onTriggered: Qt.quit()
    }
}