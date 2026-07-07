//@ pragma UseQApplication
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import "Components/Bar"
import "Components/Workspaces"
import "Components/Frame" as Frame
import "Components/OSD" as OSD
import "Components/GameMode" as GameMode
import "Components/PowerMenu" as PowerMenu
import "Components/Clipboard" as Clipboard

ShellRoot {
    id: shellRoot

    Matugen {
        id: matugen
    }

    property string font: "Fira Sans"
    property int barHeight: 40
    property int frameThickness: 15
    property int cornerRadius: 20

    Bar {
        barBackground: matugen.surface
        fontColor: "#FFFFFF"
        primaryColor: matugen.primary
        onPrimary: matugen.foregroundPrimary
        primaryContainer: matugen.primaryContainer
        onPrimaryContainer: matugen.foregroundPrimaryContainer
        secondaryColor: matugen.tertiary
        onSecondaryColor: matugen.foregroundTertiary
        moduleBackground: matugen.surfaceVariant
        font: shellRoot.font
        barHeight: shellRoot.barHeight
    }

    OSD.Main {
        backgroundColor: matugen.surface
        accentColor: matugen.primary
        inactiveAccentColor: matugen.primaryContainer
    }

    GameMode.Main {
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        accentColor: matugen.primary
        inactiveAccentColor: matugen.primaryContainer
        fontColor: matugen.foregroundPrimary
        errorColor: matugen.error
    }

    PowerMenu.Main {
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        accentColor: matugen.primary
        fontColor: matugen.foregroundPrimary
    }

    Clipboard.Main {
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        accentColor: matugen.primary
        fontColor: matugen.foregroundPrimary
    }

    Frame.Corners {
        cornerSize: shellRoot.cornerRadius
        backgroundColor: matugen.surface
    }

    Variants {
        id: leftFrameVariants
        model: Quickshell.screens

        Frame.Left {
            id: leftFrame
            required property var modelData
            frameThickness: shellRoot.frameThickness
            backgroundColor: matugen.surface

            WorkspacePanel {
                id: workspacePanel
                parent: leftFrame.frameItem
                modelData: leftFrame.modelData
                surface: matugen.surface
                primaryColor: matugen.primary
                primaryInactive: matugen.primaryContainer
                secondaryColor: matugen.tertiary
                secondaryInactive: matugen.tertiaryContainer
                panelWidth: 40
            }
        }
    }

    Variants {
        id: rightFrameVariants
        model: Quickshell.screens

        Frame.Right {
            id: rightFrame
            required property var modelData
            frameThickness: shellRoot.frameThickness
            backgroundColor: matugen.surface
        }
    }

    Variants {
        id: bottomFrameVariants
        model: Quickshell.screens

        Frame.Bottom {
            id: bottomFrame
            required property var modelData
            frameThickness: shellRoot.frameThickness
            backgroundColor: matugen.surface
        }
    }
}
