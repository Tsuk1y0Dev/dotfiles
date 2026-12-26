import Quickshell
import QtQuick
import Quickshell.Hyprland
import QtQuick.Layouts
import "services"

PanelWindow {
	id: bar
	implicitHeight: 30
	color: "transparent"
	visible: false

	anchors {
		top: true
		left: true
		right: true
	}

	GlobalShortcut {
		name: "toggleBar"
		description: "Toggle status bar visible"
		onPressed: bar.visible = !bar.visible
	}

	Rectangle {
		color: Qt.rgba( 16/255, 20/255, 30/255, 0.0)
		anchors.fill: parent
		radius: 12

		RowLayout {
			anchors {
				fill: parent
				leftMargin: 15
				rightMargin: 15
			}

			spacing: 12

			Text {
				Layout.alignment: Qt.AlignVCenter
				color: "white"
				text: HyprlandData.currentWorkspaceId
				font.pixelSize: 15
				font.weight: 700
				font.family: "JetBrainsMono Nerd Font"

			}

			Text {
				Layout.alignment: Qt.AlignVCenter
				Layout.maximumWidth: 600
				elide: Text.ElideRight
				color: "white"
				text: HyprlandData.activeWindowTitle
				font.pixelSize: 15
				font.family: "JetBrainsMono Nerd Font"
			}

			Item{
				Layout.fillWidth: true
			}

			// Battery
			Text {
				visible: Battery.available
				Layout.alignment: Qt.AlignVCenter
				color: Battery.percentage <= 15 && !Battery.charging ? "#f38ba8" : "white"
				text: Battery.icon + " " + Battery.percentage + "%"
				font.pixelSize: 15
				font.family: "JetBrainsMono Nerd Font"
			}

			// Clock
			Text {
				Layout.alignment: Qt.AlignVCenter
				color: "white"
				text: Time.time
				font.pixelSize: 15
				font.family: "JetBrainsMono Nerd Font"
			}
		}
	}
}
