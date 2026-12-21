local awful = require('awful')
local wibox = require('wibox')
local gears = require('gears')
local beautiful = require('beautiful')
local separator = require('widgets.separator')

local mysystray = wibox.widget({
    wibox.widget.systray(),
    separator,
    layout = wibox.layout.fixed.horizontal,
})

local function update_systray()
    awful.spawn.easy_async({
        'busctl',
        '--user',
        'get-property',
        'org.kde.StatusNotifierWatcher',
        '/StatusNotifierWatcher',
        'org.kde.StatusNotifierWatcher',
        'RegisteredStatusNotifierItems',
    }, function(out, _, _, code)
        -- output looks like: as 2 "item1" "item2"
        local count = (code == 0) and tonumber(out:match('^as%s+(%d+)')) or 0
        mysystray.visible = count > 0
    end)
end

gears.timer({
    timeout = 2,
    autostart = true,
    call_now = true,
    callback = update_systray,
})

return mysystray
