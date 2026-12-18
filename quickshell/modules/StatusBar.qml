pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import qs.services
import qs.components

Item {
  id: root

  readonly property int barWidth: 220
  readonly property int barHeight: 55
  readonly property int barPadding: 10

  implicitWidth: barWidth
  implicitHeight: barHeight

  Rectangle {
    id: bar

    z: 1

    antialiasing: true

    width: root.barWidth
    height: root.barHeight
    color: Theme.fluffWhite
    rotation: -1.28

    Rectangle {
      id: redLine

      antialiasing: true

      anchors.left: bar.left
      anchors.leftMargin: 20
      width: 2
      height: root.barHeight
      color: Theme.crushRed
    }

    Row {
      anchors.right: bar.right
      anchors.rightMargin: 10
      anchors.verticalCenter: bar.verticalCenter

      spacing: 20

      VolumeDoodle {
        size: 0.19
      }

      BluetoothDoodle {
        size: 0.15
      }

      WifiDoodle {
        size: 0.2
      }

      Row {
        id: row

        readonly property int textSize: 22
        readonly property string fontFamily: Theme.fontPencil
        readonly property color color: Theme.somethingBrown

        spacing: 5

        Text {
          id: battery
          text: Battery.batteryPercentage

          font.family: row.fontFamily
          font.pixelSize: row.textSize
          color: row.color
        }
        Text {
          id: percent
          text: "%"

          font.family: row.fontFamily
          font.pixelSize: row.textSize
          color: row.color
        }
      }
    }

    Repeater {
      id: repeater
      model: 5

      readonly property int barWidth: root.barWidth

      delegate: Rectangle {
        required property int index

        y: (index + 1) * bar.height / (repeater.count + 1)

        antialiasing: true

        width: repeater.barWidth
        height: 1
        color: Theme.somethingBrown
        opacity: 0.2
      }
    }
  }

  Rectangle {
    id: barShadow

    z: 0

    antialiasing: true

    anchors.verticalCenter: bar.verticalCenter
    anchors.horizontalCenter: bar.horizontalCenter
    anchors.horizontalCenterOffset: -10
    anchors.verticalCenterOffset: 10
    width: root.barWidth
    height: root.barHeight
    color: Theme.somethingBrown
    rotation: -0.3
  }
}
