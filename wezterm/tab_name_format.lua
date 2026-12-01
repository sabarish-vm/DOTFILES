local wezterm = require("wezterm")
wezterm.on("format-tab-title", function(tab, _, _, _, _, _)
	local user_title = tab.tab_title
	local index = tab.tab_index + 1
	local text = " " .. index
	if user_title and #user_title > 0 then
		text = text .. ": "
		return {
			{ Text = text .. user_title .. " " },
		}
	else
		return {
			{ Text = " " .. index .. " " },
		}
	end
end)
