pragma Singleton
import Quickshell.Bluetooth
import QtQuick

QtObject {
  readonly property BluetoothAdapter adapter: Bluetooth.defaultAdapter
  readonly property BluetoothDevice activeDevice: Bluetooth.devices.values.find(device => device.connected)
  readonly property bool bluetoothIsActive: adapter?.enabled ? true : false
}
