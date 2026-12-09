import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Shape {
  id: root
  preferredRendererType: Shape.CurveRenderer

  readonly property real baseWidth: 86.5461
  readonly property real baseHeight: 91
  readonly property string decagonPath: "M43.2731 0L55.0837 9.15062L70.0173 8.68973L74.1937 23.0348L86.5461 31.4397L81.4931 45.5L86.5461 59.5603L74.1937 67.9651L70.0173 82.3103L55.0837 81.8494L43.2731 91L31.4624 81.8494L16.5288 82.3103L12.3524 67.9651L0 59.5603L5.05307 45.5L0 31.4397L12.3524 23.0348L16.5288 8.68973L31.4624 9.15062L43.2731 0Z"

  property color color: Theme.pencilYellow
  property real size: 1
  property bool hasBorder: false
  property int borderWidth: 1

  property bool dashed: false
  property real dashInset: 4
  property real dashWidth: 1.4
  property color dashColor: Theme.flushPink
  property var dashPattern: [5, 4]

  width: baseWidth * size
  height: baseHeight * size

  ShapePath {
    fillColor: root.color
    scale: Qt.size(root.size, root.size)
    strokeWidth: root.hasBorder ? root.borderWidth : 0

    PathSvg {
      path: root.decagonPath
    }
  }

  Shape {
    visible: root.dashed
    preferredRendererType: Shape.CurveRenderer

    x: root.dashInset
    y: root.dashInset
    width: root.width - root.dashInset * 2
    height: root.height - root.dashInset * 2

    ShapePath {
      fillColor: "transparent"
      strokeColor: root.dashColor
      strokeWidth: root.dashWidth
      strokeStyle: ShapePath.DashLine
      dashPattern: root.dashPattern
      scale: Qt.size((root.width - root.dashInset * 2) / root.baseWidth, (root.height - root.dashInset * 2) / root.baseHeight)

      PathSvg {
        path: root.decagonPath
      }
    }
  }
}
