import QtQuick
import QtQuick.Layouts
import Quickshell

Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: bar
            required property var modelData
            screen: modelData

            implicitHeight: Theme.barHeight
            color: Theme.barBackground

            anchors {
                top: !Theme.barAtBottom
                bottom: Theme.barAtBottom
                left: true
                right: true
            }

            RowLayout {
                spacing: Theme.barBackground

                anchors {
                    fill: parent
                    leftMargin: Theme.barHorizontalMargin
                    rightMargin: Theme.barHorizontalMargin
                }

                ClockWidget {
                    // id: trayWidget
                    // parentWindow: bar
                    barHeight: bar.implicitHeight
                }
            }
        }
    }
}
