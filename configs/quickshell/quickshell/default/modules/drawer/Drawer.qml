import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

import qs.configs
import qs.components
import qs.states
import qs.modules.drawer.contents

Loader {
    active: ApplicationState.showDrawer
    sourceComponent: PanelWindow {
        id: root

        anchors {
            top: true
            bottom: true
            right: true
        }
        screen: ApplicationState.screen
        exclusionMode: ApplicationState.pinDrawer ? ExclusionMode.Auto : ExclusionMode.Normal
        implicitWidth: ApplicationState.drawerWidth

        WlrLayershell.keyboardFocus: ApplicationState.focusDrawer ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.OnDemand
        Shortcut {
            sequence: "Escape"
            onActivated: {
                ApplicationState.focusDrawer = false;
            }
        }

        color: Colors.background0

        Padding {
            width: parent.width
            height: parent.height

            Column {
                id: column
                width: parent.width
                height: parent.height
                spacing: Spacing.lg

                ContentControl {
                    id: contentControl
                }

                Flickable {
                    width: parent.width
                    height: column.height - contentControl.height - column.spacing
                    contentHeight: contentLoader.height
                    clip: true
                    boundsBehavior: Flickable.StopAtBounds

                    Loader {
                        id: contentLoader
                        width: parent.width

                        sourceComponent: {
                            const contents = {
                                connection: connectionContent,
                                notification: notificationContent,
                                system: systemContent,
                                audio: audioContent
                            };
                            return contents[ApplicationState.drawerContent];
                        }
                    }
                }

                Component {
                    id: connectionContent
                    ConnectionContent {}
                }

                Component {
                    id: notificationContent
                    NotificationContent {}
                }

                Component {
                    id: systemContent
                    SystemContent {}
                }

                Component {
                    id: audioContent

                    AudioContent {}
                }
            }
        }
    }
}
