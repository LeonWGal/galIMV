import QtQuick

Rectangle {
    id: backdrop
    required property color canvas
    property color accent: "transparent" // Compatibility with existing GalBackdrop callers.
    required property bool dark
    color: canvas

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.tint(backdrop.canvas, Qt.rgba(1, 1, 1, backdrop.dark ? .095 : .58)) }
            GradientStop { position: .5; color: backdrop.canvas }
            GradientStop { position: 1; color: backdrop.dark ? Qt.darker(backdrop.canvas, 1.18) : Qt.tint(backdrop.canvas, "#66ffffff") }
        }
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0; color: Qt.rgba(1, 1, 1, backdrop.dark ? .055 : .42) }
            GradientStop { position: .68; color: "transparent" }
            GradientStop { position: 1; color: Qt.rgba(0, 0, 0, backdrop.dark ? .13 : .045) }
        }
    }
}
