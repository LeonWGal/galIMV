import QtQuick
import QtQuick.Controls
import "GalTheme.js" as Gal

Switch {
    id: control
    required property color ink
    required property color muted
    required property color rim
    required property color track
    required property color accent
    required property color onAccent
    required property color focusInk
    property int motion: 150

    implicitHeight: Math.max(36, implicitContentHeight + 8)
    padding: 4
    spacing: 12
    hoverEnabled: true
    focusPolicy: Qt.StrongFocus
    Accessible.name: text
    onVisualFocusChanged: if (visualFocus) Gal.revealFocusedItem(control)
    Keys.onReturnPressed: click()
    Keys.onEnterPressed: click()

    background: Rectangle {
        radius: 8
        color: control.hovered || control.down
               ? Qt.rgba(control.ink.r, control.ink.g, control.ink.b, control.down ? .08 : .04)
               : "transparent"
        border.width: control.visualFocus ? 2 : 0
        border.color: control.focusInk
    }

    indicator: Rectangle {
        implicitWidth: 36
        implicitHeight: 20
        x: control.mirrored ? control.leftPadding : control.width - control.rightPadding - width
        y: (control.height - height) / 2
        radius: height / 2
        color: control.checked ? control.accent : control.track
        border.color: control.checked ? control.accent : control.rim
        opacity: control.enabled ? 1 : .55

        Rectangle {
            width: 14
            height: width
            radius: width / 2
            y: 3
            x: control.checked !== control.mirrored ? parent.width - width - 3 : 3
            color: control.checked ? control.onAccent : control.muted
            Behavior on x { NumberAnimation { duration: control.motion; easing.type: Easing.OutCubic } }
        }
    }

    contentItem: Text {
        text: control.text
        color: control.enabled ? control.ink : control.muted
        font.family: Gal.interfaceFont()
        font.pixelSize: Gal.typography.body
        leftPadding: control.mirrored ? control.indicator.width + control.spacing : 0
        rightPadding: control.mirrored ? 0 : control.indicator.width + control.spacing
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.WordWrap
    }
}
