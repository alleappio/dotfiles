local awful = require('awful')
local wibox = require('wibox')
local gears = require('gears')
local beautiful = require('beautiful')

local clock_text = wibox.widget({
    text = '',
    font = beautiful.font,
    widget = wibox.widget.textbox,
})

local clock = wibox.widget({
    {
        { clock_text, layout = wibox.layout.fixed.horizontal },
        left = 8,
        widget = wibox.container.margin,
    },
    bg = beautiful.bg_normal,
    widget = wibox.container.background,
})

awful.tooltip({
    objects = { clock },
    timer_function = function()
        return os.date('%A, %B %d, %Y, %H:%M:%S')
    end,
})

gears.timer({
    timeout = 60,
    autostart = true,
    call_now = true,
    callback = function()
        clock_text.text = os.date('%d %b %H:%M')
    end,
})

return clock
