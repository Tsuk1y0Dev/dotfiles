pragma Singleton

import Quickshell
import QtQuick

Singleton {
	id: root
	readonly property string time: Qt.formatTime(clock.date, "hh:mm:ss ap")

	SystemClock {
		id: clock
		precision: SystemClock.seconds
	}
}

