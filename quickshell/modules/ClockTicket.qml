import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services
import qs.components

Rectangle {
  id: ticket

  property int padding: 14

  implicitWidth: 170
  implicitHeight: 55

  rotation: -4.07

  color: Theme.white

  DashedLinesInside {
    anchors.fill: parent
  }

  Text {
    anchors.left: ticket.left
    anchors.leftMargin: ticket.padding
    anchors.verticalCenter: ticket.verticalCenter

    font.family: Theme.fontFamily
    font.pixelSize: 24
    font.weight: Font.Black

    color: Theme.diffColorText

    text: Time.weekday
  }

  Text {
    anchors.horizontalCenter: ticket.horizontalCenter
    anchors.verticalCenter: ticket.verticalCenter

    font.family: Theme.fontFamily
    font.pixelSize: 22
    font.weight: Font.Bold

    color: Theme.dark

    text: Time.time
  }

  Column {
    id: date

    // first time makin properties clicked somehow lol
    readonly property int fontWeight: Font.Black
    readonly property int fontSize: 15

    anchors.right: ticket.right
    anchors.rightMargin: ticket.padding
    anchors.verticalCenter: ticket.verticalCenter

    Text {
      anchors.horizontalCenter: date.horizontalCenter

      font.family: Theme.fontFamily
      font.weight: date.fontWeight
      font.pixelSize: date.fontSize

      color: Theme.diffColorText

      text: Time.day
    }
    Text {
      anchors.horizontalCenter: date.horizontalCenter

      font.family: Theme.fontFamily
      font.weight: date.fontWeight
      font.pixelSize: date.fontSize

      color: Theme.yetAnotherColorText

      text: Time.month
    }
  }
}
