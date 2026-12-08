import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.services
import qs.components

Item {
  id: root

  implicitWidth: ticket.width
  implicitHeight: ticket.height

  Rectangle {
    id: ticket

    antialiasing: true

    z: 1

    property int padding: 14

    implicitWidth: 170
    implicitHeight: 55

    rotation: -4.07

    color: Theme.fluffWhite

    DashedLinesInside {
      anchors.fill: parent
    }

    BorderedText {
      anchors.left: ticket.left
      anchors.leftMargin: ticket.padding
      anchors.verticalCenter: ticket.verticalCenter

      text: Time.weekday
      textColor: Theme.bathBlue
      fontWeight: Font.Black
      fontSize: 24

      strokeColor: "white"
    }

    Row {
      id: clock

      z: 1

      readonly property string fontFamily: Theme.fontFamily
      readonly property int fontWeight: Font.Bold
      readonly property int fontSize: 24

      anchors.horizontalCenter: ticket.horizontalCenter
      anchors.verticalCenter: ticket.verticalCenter
      spacing: 4

      Text {
        color: Theme.somethingBrown
        font.family: clock.fontFamily
        font.weight: clock.fontWeight
        font.pixelSize: clock.fontSize

        text: Time.hour
      }
      Text {
        color: Theme.somethingBrown
        font.family: clock.fontFamily
        font.weight: clock.fontWeight
        font.pixelSize: clock.fontSize

        text: ":"
      }
      Text {
        color: Theme.flushPink
        font.family: clock.fontFamily
        font.weight: clock.fontWeight
        font.pixelSize: clock.fontSize

        text: Time.minutes
      }
    }

    Rectangle {
      z: 0

      antialiasing: true

      anchors.horizontalCenter: ticket.horizontalCenter
      anchors.verticalCenter: ticket.verticalCenter
      anchors.horizontalCenterOffset: 20
      width: 40
      height: 28

      color: Theme.somethingBrown

      DashedLinesInside {
        anchors.fill: parent
        inset: 3
        borderWidth: 1
      }
    }

    Column {
      id: date

      z: 1

      // first time makin properties clicked somehow lol
      readonly property int fontWeight: Font.Black
      readonly property int fontSize: 15

      anchors.right: ticket.right
      anchors.rightMargin: ticket.padding
      anchors.verticalCenter: ticket.verticalCenter

      BorderedText {
        anchors.horizontalCenter: date.horizontalCenter

        text: Time.day
        textColor: Theme.bathBlue
        fontWeight: date.fontWeight
        fontSize: date.fontSize
        strokeWidth: 1

        strokeColor: "white"
      }
      BorderedText {
        anchors.horizontalCenter: date.horizontalCenter

        text: Time.month
        textColor: Theme.pencilYellow
        fontWeight: date.fontWeight
        fontSize: date.fontSize
        strokeWidth: 1

        strokeColor: "white"
      }
    }

    Rectangle {
      z: 0

      antialiasing: true

      anchors.right: ticket.right
      anchors.verticalCenter: ticket.verticalCenter
      anchors.rightMargin: ticket.padding - 4
      width: 15
      height: 40

      color: Theme.flushPink

      DashedLinesInside {
        anchors.fill: parent
        color: Theme.fluffWhite
        borderWidth: 1
        inset: 2
      }
    }
  }

  Rectangle {
    id: shadow

    antialiasing: true

    z: 0

    implicitWidth: ticket.width
    implicitHeight: ticket.height
    anchors.top: root.top
    anchors.topMargin: 9
    anchors.horizontalCenter: root.horizontalCenter
    anchors.horizontalCenterOffset: 7

    color: Theme.somethingBrown

    rotation: -5.65
  }

  Star {
    z: 2

    anchors.left: ticket.left
    anchors.top: ticket.top
    anchors.topMargin: -6
    anchors.leftMargin: -15
    rotation: 20

    hasBorder: true
    borderWidth: 2
  }
  Star {
    z: 2

    anchors.right: ticket.right
    anchors.bottom: ticket.bottom
    anchors.bottomMargin: -6
    anchors.rightMargin: -15
    rotation: 5

    hasBorder: true
    borderWidth: 2
  }

  SequentialAnimation on rotation {
    id: animation

    loops: Animation.Infinite

    readonly property int duration: 5000

    NumberAnimation {
      to: 2
      duration: animation.duration
      easing.type: Easing.InOutSine
    }

    NumberAnimation {
      to: -2
      duration: animation.duration
      easing.type: Easing.InOutSine
    }
  }
}
