import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Item {
  id: root

  // TODO: Decide if this is worth for the idea
  // enum BorderPosition {
  //   Inside,
  //   Center,
  //   Outside
  // }
  // readonly property bool inside: borderPosition === BorderedText.Inside
  // readonly property real drawnStroke: borderPosition === BorderedText.Center ? strokeWidth : strokeWidth * 2
  // property int borderPosition: BorderedText.Center

  property string text: "T"
  property color textColor: Theme.fluffWhite
  property string fontFamily: Theme.fontFamily
  property int fontWeight: Font.Normal
  property int fontSize: 14

  property color strokeColor: Theme.fluffWhite
  property int strokeWidth: 2
  property bool isDashedLine: false
  property var dashStyle: [4, 2]

  FontMetrics {
    id: fontMetrics
    font.family: root.fontFamily
    font.weight: root.fontWeight
    font.pixelSize: root.fontSize
  }

  TextMetrics {
    id: textMetrics
    text: root.text
    font: fontMetrics.font
  }

  implicitWidth: textMetrics.advanceWidth
  implicitHeight: fontMetrics.height

  Shape {
    anchors.fill: parent
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      fillColor: root.textColor
      strokeColor: root.strokeColor
      strokeWidth: root.strokeWidth
      strokeStyle: root.isDashedLine ? ShapePath.DashLine : ShapePath.SolidLine
      dashPattern: root.dashStyle
      PathText {
        y: 0
        text: textMetrics.text
        font: fontMetrics.font
      }
    }
  }
}
