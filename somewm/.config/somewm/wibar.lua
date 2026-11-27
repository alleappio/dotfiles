local awful = require('awful')
local wibox = require('wibox')
local gears = require('gears')
local beautiful = require('beautiful')

return function(s)
    local mytextclock = require('widgets.clock')
    local mymainmenu = require('config.menu')
    local mylauncher = awful.widget.launcher({ image = beautiful.awesome_icon, menu = mymainmenu })
    local myaudio = require('widgets.audio')
    local mycapslock = require('widgets.capslock')
    local separator = require('widgets.separator')
    local network = require('widgets.network')
    local mysystray = require('widgets.systray')

    return awful.wibar({
        position = 'top',
        screen = s,
        height = 23,
        widget = {
            layout = wibox.layout.align.horizontal,
            expand = 'inside',
            {
                layout = wibox.layout.fixed.horizontal,
                mylauncher,
                s.mytaglist,
                s.mypromptbox,
            },
            s.mytasklist,
            {
                layout = wibox.layout.fixed.horizontal,
                mycapslock,
                network,
                separator,
                myaudio,
                separator,
                mysystray,
                mytextclock,
                separator,
                s.mylayoutbox,
            },
        },
    })
end
