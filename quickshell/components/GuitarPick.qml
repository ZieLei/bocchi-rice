import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Shape {
  id: guitarPick

  property color color: Theme.bathBlue
  property real size: 1
  property bool hasBorder: false
  property int borderWidth: 2

  preferredRendererType: Shape.CurveRenderer

  implicitWidth: 400 * size
  implicitHeight: 400 * size

  ShapePath {
    fillColor: guitarPick.color
    scale: Qt.size(guitarPick.size, guitarPick.size)
    strokeWidth: guitarPick.hasBorder ? guitarPick.borderWidth : 0

    PathSvg {
      path: "M390.959 80.729 C383.864 196.678 330.273 290.912 237.446 361.495 C228.33 368.426 203.923 389.132 192.789 386.872 C186.545 385.605 157.618 362.35 150.82 356.956 C79.926 300.694 25.387 203.602 11.675 114.255 C9.954 103.04 9.533 89.409 9.018 76.673 C8.641 67.347 11.996 59.067 18.004 54.491 C32.696 43.303 52.098 37.348 69.247 31.964 C163.149 2.485 247.883 8.403 339.547 42.043 C350.827 46.182 374.232 55.237 385.842 65.455 C389.465 68.643 391.354 74.28 390.959 80.729 Z"
    }
  }
}
