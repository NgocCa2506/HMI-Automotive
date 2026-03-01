import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12

Window {
    id: windowIVI
    width: 1440
    height: 720
    visible: true
    title: "Interface"

    // Loader để load màn hình
    Loader {
        id: pageLoader
        anchors.fill: parent
        source: "IVIWindow.qml"
    }
}
