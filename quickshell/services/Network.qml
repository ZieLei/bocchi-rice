pragma Singleton
import Quickshell.Networking
import QtQuick

QtObject {
  readonly property var wifiDevice: Networking.devices.values.find(d => d.type === DeviceType.Wifi) ?? null
  readonly property var activeNetwork: wifiDevice?.networks.values.find(n => n.connected) ?? null
  readonly property real strength: activeNetwork?.signalStrength ?? 0

  readonly property int level: !activeNetwork ? 0 : strength > 0.66 ? 3 : strength > 0.33 ? 2 : 1
}
