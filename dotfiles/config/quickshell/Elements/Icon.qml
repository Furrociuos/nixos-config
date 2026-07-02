import QtQuick

Text {
    required property string icon
    required property color iconColor
    required property int size
    text: icon
    font.family: "Material Symbols Rounded"
    font.pixelSize: size
    color: iconColor
}
