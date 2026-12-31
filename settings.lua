data:extend{
    {
        order = "a",
        name = "VariantHotkeys-arrangement",
        type = "string-setting",
        setting_type = "runtime-per-user",
        allowed_values = {"factoriopedia", "handmade"},
        default_value = "factoriopedia",
    },
    {
        order = "aa",
        name = "VariantHotkeys-looping",
        type = "bool-setting",
        setting_type = "runtime-per-user",
        default_value = true,
    },
    {
        order = "b",
        name = "VariantHotkeys-switch-message",
        type = "bool-setting",
        setting_type = "runtime-per-user",
        default_value = false,
    },
    -- Legacy: the old Mode setting, kept hidden so players' existing choice can be carried over to the new settings. The mod never writes it. See control/legacy-settings.lua.
    {
        order = "a",
        name = "VariantHotkeys-mode",
        type = "string-setting",
        setting_type = "runtime-per-user",
        allowed_values = {"factoriopedia-looping", "factoriopedia-non-looping", "handmade"},
        default_value = "factoriopedia-looping",
        hidden = true,
    },
    -- Which settings migrations a player has had. The default must stay 0, so that settings from before this existed get them all. See control/legacy-settings.lua.
    {
        order = "a",
        name = "VariantHotkeys-schema",
        type = "int-setting",
        setting_type = "runtime-per-user",
        default_value = 0,
        minimum_value = 0,
        hidden = true,
    },
}