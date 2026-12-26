pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
	id: root

	readonly property int currentWorkspaceId: Hyprland.focusedWorkspace?.id ?? 0
	readonly property string activeWindowTitle: Hyprland.activeToplevel?.title ?? "title"
	readonly property var workspaces: Hyprland.workspaces
}
