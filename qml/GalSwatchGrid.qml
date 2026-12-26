import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "GalTheme.js" as Gal

ColumnLayout {
    id: picker
    required property string title
    required property var options // Objects with key, label, color, and ink.
    required property string selectedKey
    required property color ink
    required property color border
    property int maximumColumns: 6
    property int minimumTileWidth: 62
    property int tileHeight: 50
    signal selected(string key)
    spacing: 8
    Accessible.role: Accessible.Grouping
    Accessible.name: title

    Text {
        text: picker.title
        color: picker.ink
        font.family: Gal.interfaceFont()
        font.pixelSize: Gal.typography.body
        font.weight: Font.DemiBold
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
    }

    Grid {
        id: grid
        Layout.fillWidth: true
        LayoutMirroring.childrenInherit: true
        columns: Math.max(1, Math.min(picker.maximumColumns, Math.floor((width + spacing) / (picker.minimumTileWidth + spacing))))
        spacing: 6
        readonly property real tileWidth: Math.max(0, (width - (columns - 1) * spacing) / columns)
        readonly property int selectionIndex: Math.max(0, picker.options.findIndex(option => option.key === picker.selectedKey))
        property int keyboardIndex: -1

        function focusIndex(index) {
            const next = swatches.itemAt(Math.max(0, Math.min(swatches.count - 1, index)));
            if (next) {
                next.forceActiveFocus(Qt.TabFocusReason);
                keyboardIndex = next.index;
            }
        }

        Repeater {
            id: swatches
            model: picker.options
            delegate: AbstractButton {
                id: swatch
                required property var modelData
                required property int index
                readonly property bool current: picker.selectedKey === modelData.key
                objectName: picker.objectName + "-" + modelData.key
                width: grid.tileWidth
                height: picker.tileHeight
                leftPadding: 5
                rightPadding: 5
                topPadding: 1
                bottomPadding: 1
                text: modelData.label
                hoverEnabled: true
                focusPolicy: index === (grid.keyboardIndex < 0 ? grid.selectionIndex : grid.keyboardIndex)
                             ? Qt.StrongFocus : Qt.ClickFocus
                Accessible.role: Accessible.RadioButton
                Accessible.name: picker.title + " · " + text
                Accessible.checkable: true
                Accessible.checked: current
                onVisualFocusChanged: if (visualFocus) Gal.revealFocusedItem(swatch)
                ToolTip.visible: hovered || visualFocus
                ToolTip.delay: 450
                ToolTip.text: text + " · " + modelData.color
                onClicked: {
                    grid.keyboardIndex = index;
                    picker.selected(modelData.key);
                }
                Keys.onLeftPressed: grid.focusIndex(index + (mirrored ? 1 : -1))
                Keys.onRightPressed: grid.focusIndex(index + (mirrored ? -1 : 1))
                Keys.onUpPressed: grid.focusIndex(index - grid.columns)
                Keys.onDownPressed: grid.focusIndex(index + grid.columns)
                Keys.onReturnPressed: picker.selected(modelData.key)
                Keys.onEnterPressed: picker.selected(modelData.key)
                Keys.onPressed: event => {
                    if (event.key === Qt.Key_Home) {
                        grid.focusIndex(0);
                        event.accepted = true;
                    } else if (event.key === Qt.Key_End) {
                        grid.focusIndex(swatches.count - 1);
                        event.accepted = true;
                    }
                }

                background: Rectangle {
                    radius: 8
                    color: swatch.modelData.color
                    border.width: swatch.visualFocus ? 3 : swatch.current ? 2 : 1
                    border.color: swatch.current || swatch.visualFocus ? picker.ink : picker.border

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: swatch.visualFocus ? 3 : 2
                        radius: 6
                        color: "transparent"
                        visible: swatch.current || swatch.hovered || swatch.visualFocus
                        border.width: swatch.visualFocus || swatch.down ? 2 : 1
                        border.color: swatch.modelData.ink
                        opacity: swatch.current || swatch.visualFocus || swatch.down ? 1 : .45
                    }
                }
                contentItem: Text {
                    text: swatch.text
                    color: swatch.modelData.ink
                    font.family: Gal.interfaceFont()
                    font.pixelSize: Gal.typography.caption
                    font.weight: swatch.current ? Font.DemiBold : Font.Normal
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    wrapMode: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                }
            }
        }
    }
}
