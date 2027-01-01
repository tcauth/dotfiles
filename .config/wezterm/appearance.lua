-- Shared WezTerm settings.
-- Loaded by ~/.wezterm.lua and by Wezbox windows (e.g. Jarvis), which read
-- this file and call the returned function with their own config table.
return function(config, wezterm)
	config.font_size = 14
	config.font = wezterm.font("FiraCode Nerd Font")
	config.automatically_reload_config = true
	config.enable_tab_bar = true
	-- Traffic-light buttons live in the tab bar (one combined title/tab row)
	config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
	config.adjust_window_size_when_changing_font_size = false
	config.harfbuzz_features = { "calt=0" }
	config.max_fps = 120
	config.enable_kitty_graphics = true
	config.window_close_confirmation = "NeverPrompt"
	config.window_background_opacity = 0.90
	config.macos_window_background_blur = 12
	config.audible_bell = "Disabled"

	config.window_padding = {
		left = 3,
		right = 3,
		top = 3,
		bottom = 3,
	}

	-- Option+Left/Right: move back/forward one word
	config.keys = {
		{
			key = "LeftArrow",
			mods = "OPT",
			action = wezterm.action({ SendString = "\x1bb" }),
		},
		{
			key = "RightArrow",
			mods = "OPT",
			action = wezterm.action({ SendString = "\x1bf" }),
		},
	}

	config.color_scheme = "nord"

	-- Powerline tabs in the same Nord colors as the Starship prompt
	local nord = {
		bar = "#2E3440", -- nord0
		tab = "#3B4252", -- nord1
		hover = "#4C566A", -- nord3
		active = "#4C566A", -- nord3
		text = "#D8DEE9", -- nord4
		bright = "#ECEFF4", -- nord6
		divider = "#7B88A1", -- lighter nord3
	}

	config.use_fancy_tab_bar = false
	config.show_new_tab_button_in_tab_bar = true
	config.tab_max_width = 32
	config.colors = config.colors or {}
	config.colors.tab_bar = {
		background = nord.bar,
		new_tab = { bg_color = nord.bar, fg_color = nord.text },
		new_tab_hover = { bg_color = nord.hover, fg_color = nord.text },
	}

	-- Minimize / maximize / close icons; close turns red on hover
	local function button(icon, bg)
		return wezterm.format({
			{ Background = { Color = bg } },
			{ Foreground = { Color = nord.text } },
			{ Text = "  " .. icon .. "  " },
		})
	end
	local icons = wezterm.nerdfonts
	config.tab_bar_style = {
		window_hide = button(icons.cod_chrome_minimize, nord.bar),
		window_hide_hover = button(icons.cod_chrome_minimize, nord.hover),
		window_maximize = button(icons.cod_chrome_maximize, nord.bar),
		window_maximize_hover = button(icons.cod_chrome_maximize, nord.hover),
		window_close = button(icons.cod_chrome_close, nord.bar),
		window_close_hover = button(icons.cod_chrome_close, "#BF616A"), -- nord11
	}

	-- "C:\WINDOWS\system32\cmd.exe" -> "cmd"; a manually set tab title wins
	local function tab_title(tab)
		if tab.tab_title and #tab.tab_title > 0 then
			return tab.tab_title
		end
		local title = tab.active_pane.title
		if title:match("^%a:\\[^|]*%.exe$") then
			title = title:match("([^\\]+)$")
		end
		return (title:gsub("%.exe$", ""))
	end

	wezterm.on("format-tab-title", function(tab, tabs, _, _, hover, max_width)
		local bg = tab.is_active and nord.active or nord.tab
		local fg = (tab.is_active or hover) and nord.bright or nord.text

		-- The arrow blends into whatever comes next: another tab or the empty bar
		local next_tab = tabs[tab.tab_index + 2]
		local next_bg = nord.bar
		if next_tab then
			next_bg = next_tab.is_active and nord.active or nord.tab
		end
		local arrow, arrow_fg = icons.pl_left_hard_divider, bg
		if next_bg == bg then
			-- Same color on both sides: a thin divider, or the arrow would be invisible
			arrow, arrow_fg = icons.pl_left_soft_divider, nord.divider
		end

		-- 3 cells are used by the inner padding and the arrow
		local label = (tab.tab_index + 1) .. "  " .. tab_title(tab)
		if wezterm.column_width(label) > max_width - 3 then
			label = wezterm.truncate_right(label, max_width - 4) .. "…"
		end
		return {
			{ Background = { Color = bg } },
			{ Foreground = { Color = fg } },
			{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
			{ Text = " " .. label .. " " },
			{ Background = { Color = next_bg } },
			{ Foreground = { Color = arrow_fg } },
			{ Text = arrow },
		}
	end)
end
