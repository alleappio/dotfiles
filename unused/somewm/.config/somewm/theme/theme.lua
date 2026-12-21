---------------------------
-- Default awesome theme --
---------------------------

local theme_assets = require('beautiful.theme_assets')
local xresources = require('beautiful.xresources')
local rnotification = require('ruled.notification')
local dpi = xresources.apply_dpi

local gfs = require('gears.filesystem')
local system_themes_path = gfs.get_themes_dir()
local user_theme_path = os.getenv('HOME') .. '/.config/somewm/theme/'
local theme_config = require('theme.theme_config')
local colors = theme_config.colors

local theme = {}

theme.font = theme_config.font_family .. ' 11'

theme.bg_normal = colors.background
theme.bg_focus = colors.primary
theme.bg_ok = colors.green
theme.bg_warning = colors.yellow
theme.bg_urgent = colors.red
theme.bg_minimize = colors.background_alt
theme.bg_systray = theme.bg_normal

theme.fg_normal = colors.foreground
theme.fg_focus = colors.background
theme.fg_ok = colors.background
theme.fg_warning = colors.background
theme.fg_urgent = colors.foreground
theme.fg_minimize = colors.foreground

theme.useless_gap = dpi(0)
theme.border_width = dpi(1)
theme.border_color_normal = colors.background
theme.border_color_active = colors.primary
theme.border_color_marked = colors.red

-- Generate taglist squares:
local taglist_square_size = dpi(4)
theme.taglist_squares_sel = theme_assets.taglist_squares_sel(taglist_square_size, theme.fg_normal)
theme.taglist_squares_unsel = theme_assets.taglist_squares_unsel(taglist_square_size, theme.fg_normal)
theme.taglist_fg_empty = colors.background_alt

-- Variables set for theming notifications:
theme.notification_font = theme_config.font_family .. ' 12'
theme.notification_bg = colors.background
theme.notification_fg = colors.foreground
theme.notification_border_color = colors.primary

-- Variables set for theming the menu:
-- menu_[bg|fg]_[normal|focus]
-- menu_[border_color|border_width]
theme.menu_submenu_icon = system_themes_path .. 'default/submenu.png'
theme.menu_font = theme_config.font_family .. ' 14'
theme.menu_height = dpi(15)
theme.menu_width = dpi(300)
-- theme.menu_border_width = dpi(1)
-- theme.menu_border_color = colors.primary

-- You can add as many variables as
-- you wish and access them by using
-- beautiful.variable in your rc.lua
--theme.bg_widget = "#cc0000"

-- Define the image to load
theme.titlebar_close_button_normal = system_themes_path .. 'default/titlebar/close_normal.png'
theme.titlebar_close_button_focus = system_themes_path .. 'default/titlebar/close_focus.png'

theme.titlebar_minimize_button_normal = system_themes_path .. 'default/titlebar/minimize_normal.png'
theme.titlebar_minimize_button_focus = system_themes_path .. 'default/titlebar/minimize_focus.png'

theme.titlebar_ontop_button_normal_inactive = system_themes_path .. 'default/titlebar/ontop_normal_inactive.png'
theme.titlebar_ontop_button_focus_inactive = system_themes_path .. 'default/titlebar/ontop_focus_inactive.png'
theme.titlebar_ontop_button_normal_active = system_themes_path .. 'default/titlebar/ontop_normal_active.png'
theme.titlebar_ontop_button_focus_active = system_themes_path .. 'default/titlebar/ontop_focus_active.png'

theme.titlebar_sticky_button_normal_inactive = system_themes_path .. 'default/titlebar/sticky_normal_inactive.png'
theme.titlebar_sticky_button_focus_inactive = system_themes_path .. 'default/titlebar/sticky_focus_inactive.png'
theme.titlebar_sticky_button_normal_active = system_themes_path .. 'default/titlebar/sticky_normal_active.png'
theme.titlebar_sticky_button_focus_active = system_themes_path .. 'default/titlebar/sticky_focus_active.png'

theme.titlebar_floating_button_normal_inactive = system_themes_path .. 'default/titlebar/floating_normal_inactive.png'
theme.titlebar_floating_button_focus_inactive = system_themes_path .. 'default/titlebar/floating_focus_inactive.png'
theme.titlebar_floating_button_normal_active = system_themes_path .. 'default/titlebar/floating_normal_active.png'
theme.titlebar_floating_button_focus_active = system_themes_path .. 'default/titlebar/floating_focus_active.png'

theme.titlebar_maximized_button_normal_inactive = system_themes_path .. 'default/titlebar/maximized_normal_inactive.png'
theme.titlebar_maximized_button_focus_inactive = system_themes_path .. 'default/titlebar/maximized_focus_inactive.png'
theme.titlebar_maximized_button_normal_active = system_themes_path .. 'default/titlebar/maximized_normal_active.png'
theme.titlebar_maximized_button_focus_active = system_themes_path .. 'default/titlebar/maximized_focus_active.png'

theme.wallpaper = theme_config.wallpaper

-- You can use your own layout icons like this:
theme.layout_fairh = system_themes_path .. 'default/layouts/fairhw.png'
theme.layout_fairv = system_themes_path .. 'default/layouts/fairvw.png'
theme.layout_floating = system_themes_path .. 'default/layouts/floatingw.png'
theme.layout_magnifier = system_themes_path .. 'default/layouts/magnifierw.png'
theme.layout_max = system_themes_path .. 'default/layouts/maxw.png'
theme.layout_fullscreen = system_themes_path .. 'default/layouts/fullscreenw.png'
theme.layout_tilebottom = system_themes_path .. 'default/layouts/tilebottomw.png'
theme.layout_tileleft = system_themes_path .. 'default/layouts/tileleftw.png'
theme.layout_tile = system_themes_path .. 'default/layouts/tilew.png'
theme.layout_tiletop = system_themes_path .. 'default/layouts/tiletopw.png'
theme.layout_spiral = system_themes_path .. 'default/layouts/spiralw.png'
theme.layout_dwindle = system_themes_path .. 'default/layouts/dwindlew.png'
theme.layout_cornernw = system_themes_path .. 'default/layouts/cornernww.png'
theme.layout_cornerne = system_themes_path .. 'default/layouts/cornernew.png'
theme.layout_cornersw = system_themes_path .. 'default/layouts/cornersww.png'
theme.layout_cornerse = system_themes_path .. 'default/layouts/cornersew.png'
theme_assets.recolor_layout(theme, colors.primary)

-- Lockscreen
theme.lockscreen_bg_color = colors.background
theme.lockscreen_fg_color = colors.foreground
theme.lockscreen_input_bg = colors.background
theme.lockscreen_border_color = colors.primary
theme.lockscreen_error_color = colors.red
theme.lockscreen_font = theme_config.font_family .. ' 14'
theme.lockscreen_font_large = theme_config.font_family .. ' bold 64'

-- Generate Awesome icon:
theme.awesome_icon = theme_assets.awesome_icon(theme.menu_height, colors.background, colors.foreground)

-- Menubar
theme.menubar_bg_focus = colors.primary
theme.menubar_fg_focus = colors.background
theme.menubar_font = theme.font

-- Define the icon theme for application icons. If not set then the icons
-- from /usr/share/icons and /usr/share/icons/hicolor will be used.
theme.icon_theme = nil

-- Set different colors for urgent notifications.
rnotification.connect_signal('request::rules', function()
    rnotification.append_rule({
        rule = { urgency = 'critical' },
        properties = { bg = '#ff0000', fg = '#ffffff' },
    })
end)

return theme

-- vim: filetype=lua:expandtab:shiftwidth=4:tabstop=8:softtabstop=4:textwidth=80
