pragma Singleton
import Quickshell.Services.UPower
import QtQuick

QtObject {
  readonly property string batteryPercentage: Math.round(UPower.displayDevice.percentage * 100)
}
