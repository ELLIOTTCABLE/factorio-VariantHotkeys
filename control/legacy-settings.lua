-- Factorio only tracks migrations per save, but settings can also live outside the save, in mod-settings.dat.
-- So each player's settings carry their own schema number, in a hidden setting: how many of these migrations they've had.
-- Append only: never reorder or remove an entry.
--
-- This is a bit unidiomatic; most advice is just 'don't change settings' meaning'; but it drives me nuts to see six
-- options in the dropdown, lol.
---@type fun(player: LuaPlayer)[]
local migrations = {
	-- 1: The single Mode setting was split into Arrangement and Looping.
	function(player)
		local settings = player.mod_settings
		-- Settings from before schema numbers existed may already have a choice in the new pair, which wins.
		local untouched = settings["VariantHotkeys-arrangement"].value == "factoriopedia" and settings["VariantHotkeys-looping"].value
		if not untouched then return end

		local mode = settings["VariantHotkeys-mode"].value
		if mode == "handmade" then
			settings["VariantHotkeys-arrangement"] = { value = "handmade" }
		elseif mode == "factoriopedia-non-looping" then
			settings["VariantHotkeys-looping"] = { value = false }
		else
			return
		end
		player.print({ "VariantHotkeys-message.mode-carried-over" })
	end,
}

-- Not in on_configuration_changed: writing a setting immediately runs other mods' on_runtime_mod_setting_changed handlers,
-- which may crash if those mods haven't migrated yet.
script.on_nth_tick(60, function()
	for _, player in pairs(game.connected_players) do
		local settings = player.mod_settings
		-- A schema newer than this version of the mod knows about runs nothing, and is left as it is.
		for schema = settings["VariantHotkeys-schema"].value + 1, #migrations do
			migrations[schema](player)
			settings["VariantHotkeys-schema"] = { value = schema }
		end
	end
end)
