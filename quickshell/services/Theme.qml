pragma Singleton
import QtQuick

QtObject {
  readonly property color highlight: "#f4a5c0"
  readonly property color diffColorText: "#7B9EFF"
  readonly property color yetAnotherColorText: "#FFE057"
  readonly property color dark: "#36232A"
  readonly property color transparent: "transparent"
  readonly property color white: "white"

  // TODO: Make the repo ship this somehow
  readonly property string fontFamily: "LINE Seed JP"
}
