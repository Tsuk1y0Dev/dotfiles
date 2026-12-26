pragma Singleton

import Quickshell
import Quickshell.Services.UPower
import QtQuick

Singleton {
	id: root

	readonly property var device: UPower.displayDevice
	readonly property bool available: device !== null && device.isLaptopBattery
	readonly property int percentage: available ? Math.round(device.percentage * 100) : 0
	readonly property bool charging: available && device.state === UPowerDeviceState.Charging
	readonly property bool pluggedIn: available && (
		device.state === UPowerDeviceState.Charging ||
		device.state === UPowerDeviceState.FullyCharged ||
		device.state === UPowerDeviceState.PendingCharge
	)

	readonly property string icon: {
		if (!available) return ""
		if (charging) return "\uf0e7"
		if (percentage >= 85) return "\uf240"
		if (percentage >= 60) return "\uf241"
		if (percentage >= 35) return "\uf242"
		if (percentage >= 15) return "\uf243"
		return "\uf244"
	}
}

