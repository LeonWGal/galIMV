import QtQuick
import QtQuick.Layouts
import "DesignSystem.js" as UI
import "GalTheme.js" as Gal

RowLayout {
    id: brand
    objectName: "viewerBrand"
    property color accentColor: Gal.accentFor(Gal.defaultAccent).darkText
    property color primaryColor: UI.design.colors.dark.text
    property color backgroundColor: UI.design.colors.dark.surface
    property color markColor: UI.design.colors.dark.selected
    property string fontFamily: Gal.interfaceFont()
    readonly property color ink: UI.readableAccent(accentColor,backgroundColor)
    readonly property var metrics: UI.design.brand
    spacing: metrics.gap
    Accessible.role: Accessible.StaticText
    Accessible.name: "galIMV"

    Rectangle {
        Layout.preferredWidth: brand.metrics.markSize
        Layout.preferredHeight: brand.metrics.markSize
        radius: brand.metrics.markRadius
        color: brand.markColor
        Image {
            anchors.centerIn: parent
            width: brand.metrics.iconSize; height: width
            source: UI.iconSource(brand.metrics.icon,brand.ink)
            sourceSize: Qt.size(width*Screen.devicePixelRatio,height*Screen.devicePixelRatio)
        }
    }
    Text {
        objectName: "brandWordmark"
        text: "galIMV"
        color: brand.primaryColor
        font.family: brand.fontFamily
        font.pixelSize: Gal.typography.brand
        font.weight: Font.DemiBold
    }
}
