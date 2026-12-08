pragma Singleton
import Quickshell
import QtQuick

Singleton {
  readonly property string hour: Qt.formatDateTime(clock.date, "HH")
  readonly property string minutes: Qt.formatDateTime(clock.date, "mm")
  readonly property string day: Qt.formatDateTime(clock.date, "dd")
  readonly property string month: Qt.formatDateTime(clock.date, "MM")
  readonly property string weekday: clock.date.toLocaleString(Qt.locale("ja_JP"), "ddd")

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
}
