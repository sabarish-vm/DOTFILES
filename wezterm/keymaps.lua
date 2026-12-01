local wezterm = require("wezterm")
local act = wezterm.action
local M = {}

function M.apply_keymap(config)
	config.disable_default_key_bindings = true
	config.leader = { mods = "SUPER", key = "a", timeout_milliseconds = 1000 }

	local keymap_definitions = {
		{
			mods = "SUPER",
			key = "r",
			action = wezterm.action.ActivateKeyTable({ name = "binding_mode", one_shot = false }),
		},
		{ mods = "SUPER", key = "-", action = wezterm.action.DecreaseFontSize },
		{ mods = "SUPER", key = "+", action = wezterm.action.IncreaseFontSize },
		{ mods = "SUPER", key = "v", action = wezterm.action.PasteFrom("Clipboard") },
		{ mods = "SUPER", key = "c", action = wezterm.action.CopyTo("Clipboard") },
		{ mods = "SUPER", key = "n", action = wezterm.action.SpawnWindow },
		{ mods = "SUPER", key = "t", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
		{ mods = "SUPER", key = "w", action = wezterm.action.CloseCurrentPane({ confirm = false }) },
		{ mods = "SUPER", key = "d", action = wezterm.action.ShowDebugOverlay },
		{ mods = "CTRL|SHIFT", key = "[", action = act.SendKey({ mods = "CTRL|SHIFT", key = "[" }) },
		{ mods = "CTRL|SHIFT", key = "]", action = act.SendKey({ mods = "CTRL|SHIFT", key = "]" }) },
		{ mods = "SUPER", key = "]", action = act.ActivateTabRelative(1) },
		{ mods = "SUPER", key = "[", action = act.ActivateTabRelative(-1) },
		{ mods = "SUPER|SHIFT", key = "P", action = act.ActivateCommandPalette },
		{ mods = "SUPER", key = "u", action = act.CharSelect },
		{ mods = "SUPER", key = "/", action = act.ActivateCopyMode },
		{ mods = "SUPER", key = "F", action = act.QuickSelect },
		{ mods = "LEADER", key = "v", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
		{ mods = "LEADER", key = "h", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	}
	for i = 1, 9 do
		table.insert(config.keys, {
			key = tostring(i),
			mods = "SUPER",
			action = wezterm.action.ActivateTab(i - 1), -- tabs are 0 indexed
		})
	end
	for _, binding in ipairs(keymap_definitions) do
		table.insert(config.keys, binding)
	end

	config.key_tables = {
		binding_mode = {
			{ key = "[", action = wezterm.action.MoveTabRelative(-1) },
			{ key = "]", action = wezterm.action.MoveTabRelative(1) },
			{ key = "h", action = wezterm.action.AdjustPaneSize({ "Left", 1 }) },
			{ key = "l", action = wezterm.action.AdjustPaneSize({ "Right", 1 }) },
			{ key = "j", action = wezterm.action.AdjustPaneSize({ "Down", 1 }) },
			{ key = "k", action = wezterm.action.AdjustPaneSize({ "Up", 1 }) },
			{ key = "r", action = wezterm.action.RotatePanes("Clockwise") },
			{ key = "q", action = wezterm.action.PopKeyTable },
			{ key = "Enter", action = wezterm.action.PopKeyTable },
		},
		copy_mode = {
			-- SEARCH TRIGGERS
			{ key = "/", mods = "NONE", action = act.Search({ CaseInSensitiveString = "" }) },
			{ key = "?", mods = "NONE", action = act.Search({ CaseInSensitiveString = "" }) },
			{ key = "Enter", mods = "NONE", action = act.CopyMode("AcceptPattern") },
			{ key = "n", mods = "CTRL", action = act.CopyMode("NextMatch") },
			{ key = "N", mods = "CTRL", action = act.CopyMode("PriorMatch") },

			-- NAVIGATION & SELECTION
			{ key = "Escape", mods = "NONE", action = act.CopyMode("Close") },
			{ key = "Space", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Cell" }) },
			{ key = "$", mods = "NONE", action = act.CopyMode("MoveToEndOfLineContent") },
			{ key = "0", mods = "NONE", action = act.CopyMode("MoveToStartOfLine") },
			{ key = "F", mods = "NONE", action = act.CopyMode({ JumpBackward = { prev_char = false } }) },
			{ key = "G", mods = "NONE", action = act.CopyMode("MoveToScrollbackBottom") },
			{ key = "z", mods = "NONE", action = act.CopyMode("MoveToViewportMiddle") },
			{ key = "O", mods = "NONE", action = act.CopyMode("MoveToSelectionOtherEndHoriz") },
			{ key = "o", mods = "NONE", action = act.CopyMode("MoveToSelectionOtherEnd") },
			{ key = "T", mods = "NONE", action = act.CopyMode({ JumpBackward = { prev_char = true } }) },
			{ key = "V", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Line" }) },
			{ key = "b", mods = "NONE", action = act.CopyMode("MoveBackwardWord") },
			{ key = "d", mods = "CTRL", action = act.CopyMode({ MoveByPage = 0.5 }) },
			{ key = "e", mods = "NONE", action = act.CopyMode("MoveForwardWordEnd") },
			{ key = "f", mods = "NONE", action = act.CopyMode({ JumpForward = { prev_char = false } }) },
			{ key = "g", mods = "NONE", action = act.CopyMode("MoveToScrollbackTop") },
			{ key = "h", mods = "NONE", action = act.CopyMode("MoveLeft") },
			{ key = "j", mods = "NONE", action = act.CopyMode("MoveDown") },
			{ key = "k", mods = "NONE", action = act.CopyMode("MoveUp") },
			{ key = "l", mods = "NONE", action = act.CopyMode("MoveRight") },
			{ key = "q", mods = "NONE", action = act.CopyMode("Close") },
			{ key = "t", mods = "NONE", action = act.CopyMode({ JumpForward = { prev_char = true } }) },
			{ key = "u", mods = "CTRL", action = act.CopyMode({ MoveByPage = -0.5 }) },
			{ key = "v", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Cell" }) },
			{ key = "v", mods = "CTRL", action = act.CopyMode({ SetSelectionMode = "Block" }) },
			{ key = "w", mods = "NONE", action = act.CopyMode("MoveForwardWord") },
			{
				key = "y",
				mods = "NONE",
				action = act.Multiple({
					act.CopyTo("ClipboardAndPrimarySelection"),
					act.CopyMode("MoveToScrollbackBottom"),
					act.CopyMode("Close"),
				}),
			},
			{ key = "LeftArrow", mods = "NONE", action = act.CopyMode("MoveLeft") },
			{ key = "UpArrow", mods = "NONE", action = act.CopyMode("MoveUp") },
			{ key = "DownArrow", mods = "NONE", action = act.CopyMode("MoveDown") },
		},
	}
end

return M
