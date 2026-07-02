import QtQuick

Rectangle {
    id: root
    required property color backgroundColor
    color: root.backgroundColor
    radius: 20

    width: row.width + 30
    height: row.height + 4
}
