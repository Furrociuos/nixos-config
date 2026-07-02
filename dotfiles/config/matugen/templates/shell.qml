import QtQuick

QtObject {
    property string primary:            "{{colors.primary.default.hex}}"
    property string foregroundPrimary:          "{{colors.on_primary.default.hex}}"
    property string primaryContainer:   "{{colors.primary_container.default.hex}}"
    property string foregroundPrimaryContainer: "{{colors.on_primary_container.default.hex}}"
    property string tertiaryContainer:  "{{colors.tertiary_container.default.hex}}"
    property string foregroundTertiaryContainer: "{{colors.on_tertiary_container.default.hex}}"
    property string secondary:          "{{colors.secondary.default.hex}}"
    property string foregroundSecondary:        "{{colors.on_secondary.default.hex}}"
    property string tertiary:           "{{colors.tertiary.default.hex}}"
    property string foregroundTertiary:         "{{colors.on_tertiary.default.hex}}"
    property string surface:            "{{colors.surface.default.hex}}"
    property string foregroundSurface:          "{{colors.on_surface.default.hex}}"
    property string surfaceVariant:     "{{colors.surface_variant.default.hex_alpha | set_alpha: 0.4}}"
    property string foregroundSurfaceVariant:   "{{colors.on_surface_variant.default.hex_alpha | set_alpha: 0.4}}"
    property string background:         "{{colors.background.default.hex}}"
    property string foregroundBackground:       "{{colors.on_background.default.hex}}"
    property string error:              "{{colors.error.default.hex}}"
}
