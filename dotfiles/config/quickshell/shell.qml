//@ pragma UseQApplication
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import "Menus/ControlCenter" as ControlCenter
import "Menus/GameMode" as GameMode

ShellRoot {
    id: shellRoot

    Matugen {
        id: matugen
    }

    ControlCenter.Main {
        id: controlCenterPanel
        backgroundColor: matugen.surface
        altBackgroundColor: matugen.surfaceVariant
        outline: matugen.outline
        accentColor: matugen.primary
        inactiveAccentColor: matugen.primaryContainer
        fontColor: matugen.foregroundPrimary
        errorColor: matugen.error
    }

    GameMode.Main {
        backgroundColor: matugen.surface
        containerColor: matugen.surfaceVariant
        outline: matugen.outline
        accentColor: matugen.primary
        inactiveAccentColor: matugen.primaryContainer
        fontColor: matugen.foregroundPrimary
        errorColor: matugen.error
    }
}
