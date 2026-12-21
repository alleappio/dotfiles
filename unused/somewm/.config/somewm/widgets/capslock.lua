local awful = require('awful')
local wibox = require('wibox')
local gears = require('gears')
local beautiful = require('beautiful')

local capslock = wibox.widget({
    {
        {
            text = 'CAPSLOCK',
            font = beautiful.font,
            widget = wibox.widget.textbox,
        },
        left = 8,
        right = 8,
        widget = wibox.container.margin,
    },
    bg = beautiful.bg_warning,
    fg = beautiful.fg_warning,
    visible = false,
    widget = wibox.container.background,
})

local function update_capslock()
    awful.spawn.easy_async_with_shell(
        'found=0; for led in /sys/class/leds/*capslock*/brightness; do ' .. '[ -r "$led" ] || continue; ' .. 'if [ "$(cat "$led")" = 1 ]; then found=1; break; fi; ' .. 'done; printf "%s\\n" "$found"',
        function(stdout) capslock.visible = stdout:match('^1%s*$') ~= nil end
    )
end

gears.timer({
    timeout = 0.5,
    autostart = true,
    call_now = true,
    callback = update_capslock,
})

return capslock
