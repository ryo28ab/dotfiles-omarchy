local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- すでに config がある場合は、ここから下だけ既存configに足してください

config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = false
config.tab_max_width = 32
config.window_background_opacity = 0.4


config.colors = config.colors or {}

config.colors.tab_bar = {
    background = "#060A14",

    active_tab = {
        bg_color = "#060A14",
        fg_color = "#00D9FF",
        intensity = "Bold",
    },

    inactive_tab = {
        bg_color = "#060A14",
        fg_color = "#6B7390",
    },

    inactive_tab_hover = {
        bg_color = "#060A14",
        fg_color = "#D7E7FF",
    },

    new_tab = {
        bg_color = "#060A14",
        fg_color = "#B45CFF",
    },

    new_tab_hover = {
        bg_color = "#060A14",
        fg_color = "#00D9FF",
    },
}

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
    local title = tab.active_pane.title

    if title == nil or title == "" then
        title = "~"
    end

    -- shell名などが長い場合に短縮
    title = title:gsub("^Copy mode: ", "")
    title = title:gsub("suzukix@omarchy:", "")
    title = title:gsub("^fish$", "~")

    if #title > 16 then
        title = title:sub(1, 16) .. "…"
    end

    local index = tostring(tab.tab_index + 1)

    if tab.is_active then
        return {
            { Background = { Color = "#060A14" } },
            { Foreground = { Color = "#00D9FF" } },
            { Text = "" },

            { Background = { Color = "#101A33" } },
            { Foreground = { Color = "#FFFFFF" } },
            { Attribute = { Intensity = "Bold" } },
            { Text = " " .. index .. " " },

            { Foreground = { Color = "#00D9FF" } },
            { Text = "● " },

            { Foreground = { Color = "#D7E7FF" } },
            { Text = title .. " " },

            { Background = { Color = "#060A14" } },
            { Foreground = { Color = "#101A33" } },
            { Text = " " },
        }
    end

    return {
        { Background = { Color = "#060A14" } },
        { Foreground = { Color = "#18213A" } },
        { Text = "" },

        { Background = { Color = "#0B1020" } },
        { Foreground = { Color = "#6B7390" } },
        { Text = " " .. index .. "  " .. title .. " " },

        { Background = { Color = "#060A14" } },
        { Foreground = { Color = "#0B1020" } },
        { Text = " " },
    }
end)

return config
