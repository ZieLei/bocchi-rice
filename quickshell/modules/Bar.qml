pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import qs.services
import qs.modules

Scope {
  id: root

  Variants {
    model: Quickshell.screens

    delegate: Component {
      PanelWindow {
        id: win

        required property var modelData
        screen: modelData

        anchors {
          top: true
          left: true
          right: true
        }
        implicitHeight: 100
        exclusiveZone: 74
        color: "transparent"

        property int margin: 12

        mask: Region {
          Region {
            item: leftIsland
          }
          Region {
            item: centerIsland
          }
          Region {
            item: rightIsland
          }
        }

        Rectangle {
          id: leftIsland
          anchors.left: parent.left
          anchors.top: parent.top
          anchors.leftMargin: win.margin
          anchors.topMargin: win.margin
          width: 300
          height: 40
          color: "pink"
        }

        ClockTicket {
          id: centerIsland
          anchors.horizontalCenter: parent.horizontalCenter
          anchors.top: parent.top
          anchors.topMargin: win.margin
        }

        Rectangle {
          id: rightIsland
          anchors.right: parent.right
          anchors.top: parent.top
          anchors.rightMargin: win.margin
          anchors.topMargin: win.margin
          width: 300
          height: 40
          color: "lightblue"
        }
      }
    }
  }
}
