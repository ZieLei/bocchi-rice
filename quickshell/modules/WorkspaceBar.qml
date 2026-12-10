pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import qs.components
import qs.services

Item {
  id: root

  readonly property var workspaces: [
    {
      id: 1,
      label: "ぼ"
    },
    {
      id: 2,
      label: "っ"
    },
    {
      id: 3,
      label: "ち"
    },
    {
      id: 4,
      label: "・"
    },
    {
      id: 5,
      label: "ざ"
    },
    {
      id: 6,
      label: "・"
    },
    {
      id: 7,
      label: "ろ"
    },
    {
      id: 8,
      label: "っ"
    },
    {
      id: 9,
      label: "く"
    },
    {
      id: 10,
      label: "！"
    }
  ]

  property Item activeWorkspace: null
  readonly property real decagonRotationIdle: 3.0
  readonly property real decagonRotationActive: 10.0

  implicitWidth: bar.width
  implicitHeight: bar.height

  GuitarPick {
    z: 1
    x: root.activeWorkspace ? row.x + root.activeWorkspace.x - 4 : 0

    anchors.verticalCenter: bar.verticalCenter
    rotation: -30
    size: 0.06
    hasBorder: true

    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: true
      shadowColor: Theme.somethingBrown
      shadowBlur: 0.5
      shadowOpacity: 0.5
    }

    Behavior on x {
      SpringAnimation {
        // Tried to do something here idk I feel like Im doing more than necessary but oh well
        spring: 4
        damping: (Hyprland.focusedWorkspace?.id === 1 || Hyprland.focusedWorkspace?.id === 10) ? 0.4 : 0.3
      }
    }
  }

  RowLayout {
    id: row
    readonly property int leftMargin: 70

    z: 2
    width: bar.width - leftMargin

    anchors.verticalCenter: bar.verticalCenter
    anchors.left: bar.left
    anchors.leftMargin: leftMargin

    Repeater {
      id: repeater
      model: root.workspaces

      delegate: Rectangle {
        id: rectangle

        required property var modelData
        readonly property bool isActive: Hyprland.focusedWorkspace?.id === modelData.id
        readonly property int textSize: 16

        width: textSize
        height: textSize
        color: Theme.seeThroughMagic

        Text {
          font.family: Theme.fontFamily
          font.pixelSize: rectangle.textSize
          font.weight: Font.Black
          color: Theme.somethingBrown

          scale: rectangle.isActive ? 1.1 : 1.0

          //TODO: posibly change the active and inactive look soon
          opacity: rectangle.isActive ? 1.0 : hover.hovered ? 0.8 : 0.5

          text: rectangle.modelData.label

          layer.enabled: !rectangle.isActive
          layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: Theme.somethingBrown
            shadowBlur: 1
            shadowOpacity: 0.5
          }

          HoverHandler {
            id: hover
          }

          Behavior on scale {
            NumberAnimation {
              duration: 300
              easing.type: Easing.OutCubic
            }
          }
          Behavior on opacity {
            NumberAnimation {
              duration: 300
              easing.type: Easing.OutCubic
            }
          }
        }

        onIsActiveChanged: if (isActive)
          root.activeWorkspace = rectangle
        Component.onCompleted: if (isActive)
          root.activeWorkspace = rectangle

        TapHandler {
          id: tap
          onTapped: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${rectangle.modelData.id} })`)
        }
        HoverHandler {
          cursorShape: Qt.PointingHandCursor
        }
      }
    }
  }

  Image {
    z: 2

    readonly property int size: 40

    source: "../assets/bocchi-chibi.png"

    anchors.verticalCenter: decagon.verticalCenter
    anchors.horizontalCenter: decagon.horizontalCenter
    width: size
    height: size

    fillMode: Image.PreserveAspectFit
    smooth: true

    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: true
      shadowColor: Theme.somethingBrown
      shadowBlur: 0.5
      shadowOpacity: 0.2
    }
  }

  Decagon {
    id: decagon

    property real spinSpeed: hoverDecagon.hovered ? root.decagonRotationActive : root.decagonRotationIdle

    z: 1

    size: hoverDecagon.hovered ? 0.82 : 0.8
    color: Theme.fluffWhite

    anchors.verticalCenter: root.verticalCenter
    anchors.verticalCenterOffset: 5

    dashed: true
    dashInset: 3
    dashWidth: 1

    HoverHandler {
      id: hoverDecagon
      cursorShape: Qt.PointingHandCursor
    }

    Behavior on spinSpeed {
      NumberAnimation {
        duration: 400
      }
    }

    Behavior on size {
      NumberAnimation {
        duration: 300
        easing.type: Easing.OutCubic
      }
    }

    FrameAnimation {
      running: true
      onTriggered: decagon.rotation = (decagon.rotation + decagon.spinSpeed * frameTime) % 360
    }
  }

  Rectangle {
    id: bar

    z: 0

    anchors.verticalCenter: decagon.verticalCenter
    anchors.left: decagon.left
    anchors.leftMargin: 10
    width: 400
    height: 45
    color: Theme.flushPink
    radius: 10

    DashedLinesInside {
      anchors.fill: parent
      color: Theme.fluffWhite
      isRounded: true
      radius: 8
      dashStyle: [4, 3]
    }
  }
  Rectangle {
    id: barShadow
    z: -1
    anchors.verticalCenter: decagon.verticalCenter
    anchors.left: decagon.left
    anchors.verticalCenterOffset: 8
    anchors.leftMargin: 17
    rotation: 1
    width: 400
    height: 45
    color: Theme.somethingBrown
    radius: 10
  }

  Decagon {
    id: decagonShadow
    z: -1
    x: 5

    property real spinSpeed: hoverDecagon.hovered ? root.decagonRotationActive : root.decagonRotationIdle

    size: hoverDecagon.hovered ? 0.82 : 0.8
    color: Theme.somethingBrown

    anchors.verticalCenter: root.verticalCenter
    anchors.verticalCenterOffset: 10

    Behavior on spinSpeed {
      NumberAnimation {
        duration: 400
      }
    }

    Behavior on size {
      NumberAnimation {
        duration: 300
        easing.type: Easing.OutCubic
      }
    }

    FrameAnimation {
      running: true
      onTriggered: decagonShadow.rotation = (decagonShadow.rotation + decagonShadow.spinSpeed * frameTime) % 360
    }
  }
}
