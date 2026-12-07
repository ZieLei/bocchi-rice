import Quickshell
import QtQuick
import qs.services

Item {
  implicitWidth: clockRow.implicitWidth
  implicitHeight: clockRow.implicitHeight

  Row {
    id: clockRow
    spacing: 2

    Text {
      text: Time.time
    }
    Text {
      text: Time.date
    }
  }
}
