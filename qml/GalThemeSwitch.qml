import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "GalTheme.js" as Gal

RowLayout {
    id: control
    required property bool dark
    required property color ink
    required property color track
    required property color activeSurface
    required property color rim
    required property color hoverSurface
    required property color focusInk
    required property var iconSource
    property string title: "Цветовая тема"
    property string lightLabel: "Светлая"
    property string darkLabel: "Тёмная"
    property int motion: 180
    signal selected(bool dark)
    spacing: 12
    Accessible.role: Accessible.Grouping
    Accessible.name: title

    Label {
        Layout.fillWidth: true
        text: control.title
        color: control.ink
        font.family: Gal.interfaceFont()
        font.pixelSize: Gal.typography.body
        wrapMode: Text.WordWrap
    }

    Rectangle {
        id: segments
        objectName: "appearanceTheme"
        readonly property real segmentWidth: (width - 8) / 2
        readonly property real naturalWidth: Math.max(180, 2 * (Math.max(lightMetrics.advanceWidth, darkMetrics.advanceWidth) + 32) + 8)
        implicitHeight: 36
        Layout.minimumWidth: 140
        Layout.preferredWidth: naturalWidth
        Layout.maximumWidth: naturalWidth
        Layout.fillWidth: true
        LayoutMirroring.childrenInherit: true
        radius: 8
        color: control.track

        TextMetrics {
            id: lightMetrics
            text: control.lightLabel
            font.family: Gal.interfaceFont()
            font.pixelSize: Gal.typography.body
        }
        TextMetrics {
            id: darkMetrics
            text: control.darkLabel
            font: lightMetrics.font
        }

        Rectangle {
            x: 4 + (control.dark !== (choices.effectiveLayoutDirection === Qt.RightToLeft) ? segments.segmentWidth : 0)
            y: 4
            width: segments.segmentWidth
            height: segments.height - 8
            radius: 6
            color: control.activeSurface
            border.color: control.rim
            Behavior on x {
                NumberAnimation { duration: control.motion; easing.type: Easing.OutCubic }
            }
        }

        Row {
            id: choices
            anchors.fill: parent
            anchors.margins: 4
            Repeater {
                id: modes
                model: [control.lightLabel, control.darkLabel]
                delegate: Button {
                    id: choice
                    required property int index
                    required property string modelData
                    readonly property bool darkMode: index === 1
                    width: segments.segmentWidth
                    height: segments.height - 8
                    padding: 0
                    text: modelData
                    hoverEnabled: true
                    focusPolicy: control.dark === darkMode ? Qt.StrongFocus : Qt.ClickFocus
                    Accessible.role: Accessible.RadioButton
                    Accessible.name: text
                    Accessible.checkable: true
                    Accessible.checked: control.dark === darkMode
                    onVisualFocusChanged: if (visualFocus) Gal.revealFocusedItem(choice)
                    onClicked: control.selected(darkMode)
                    Keys.onReturnPressed: control.selected(darkMode)
                    Keys.onEnterPressed: control.selected(darkMode)
                    Keys.onLeftPressed: selectSide(false)
                    Keys.onRightPressed: selectSide(true)

                    function selectSide(right) {
                        const nextDark = right !== (choices.effectiveLayoutDirection === Qt.RightToLeft);
                        if (nextDark !== darkMode) {
                            modes.itemAt(nextDark ? 1 : 0).forceActiveFocus(Qt.TabFocusReason);
                            control.selected(nextDark);
                        }
                    }

                    background: Rectangle {
                        radius: 6
                        color: (choice.hovered || choice.down) && control.dark !== choice.darkMode
                               ? control.hoverSurface : "transparent"
                        border.width: choice.visualFocus ? 2 : 0
                        border.color: control.focusInk
                    }

                    contentItem: Item {
                        RowLayout {
                            anchors.centerIn: parent
                            width: Math.min(implicitWidth, parent.width - 8)
                            spacing: 6
                            Image {
                                Layout.preferredWidth: 18
                                Layout.preferredHeight: 18
                                sourceSize: Qt.size(36, 36)
                                source: control.iconSource(choice.darkMode ? "moon" : "sun", control.ink)
                                fillMode: Image.PreserveAspectFit
                                Accessible.ignored: true
                            }
                            Text {
                                Layout.fillWidth: true
                                text: choice.text
                                color: control.ink
                                font: lightMetrics.font
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }
        }
    }
}
