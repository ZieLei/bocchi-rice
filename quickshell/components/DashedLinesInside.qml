import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Shape {
  id: root
  preferredRendererType: Shape.CurveRenderer

  property real inset: 4
  property real strokeWidth: 1.4
  property color color: Theme.highlight
  property var dashStyle: [4, 2]
  property real radius: 2

  ShapePath {
    fillColor: Theme.transparent
    strokeColor: Theme.highlight
    strokeWidth: root.strokeWidth
    strokeStyle: ShapePath.DashLine
    dashPattern: root.dashStyle

    PathRectangle {
      x: root.inset
      y: root.inset
      height: root.height - root.inset * 2
      width: root.width - root.inset * 2
      radius: root.radius
    }
  }
}
