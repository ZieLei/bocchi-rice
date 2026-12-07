import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services

Rectangle {
  implicitWidth: 150
  implicitHeight: 50

  rotation: -4.07

  color: "white"

  Shape {
    anchors.fill: parent
    layer.enabled: true
    layer.samples: 4

    ShapePath {
      fillColor: "transparent"
      strokeColor: Theme.highlight
    }
  }
}
