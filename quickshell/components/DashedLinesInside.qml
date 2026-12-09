import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Shape {
  id: root
  preferredRendererType: Shape.CurveRenderer

  property real inset: 4
  property real borderWidth: 1.4
  property color color: Theme.flushPink
  property var dashStyle: [4, 2]
  property bool isRounded: false
  property int radius: 2

  ShapePath {
    fillColor: Theme.seeThroughMagic
    strokeColor: root.color
    strokeWidth: root.borderWidth
    strokeStyle: ShapePath.DashLine
    dashPattern: root.dashStyle

    PathRectangle {
      x: root.inset
      y: root.inset
      height: root.height - root.inset * 2
      width: root.width - root.inset * 2
      radius: root.isRounded ? root.radius : 0
    }
  }
}
