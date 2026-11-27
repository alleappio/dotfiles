local gears = require('gears')
local awful = require('awful')
require('awful.autofocus')
local beautiful = require('beautiful')
local naughty = require('naughty')

-- Error handling
naughty.connect_signal('request::display_error', function(message, startup)
    naughty.notification({
        urgency = 'critical',
        title = 'Oops, an error happened' .. (startup and ' during startup!' or '!'),
        message = message,
    })
end)

-- Show notification if the config pre-scan found X11-specific patterns
if awesome.x11_fallback_info then
    gears.timer.delayed_call(function()
        local info = awesome.x11_fallback_info
        local msg = string.format(
            "Your config contains X11-specific code that won't work on Wayland. "
                .. 'It was loaded anyway; the code below will not do anything.\n\n'
                .. 'File: %s:%d\n'
                .. 'Pattern: %s\n'
                .. 'Code: %s\n\n'
                .. 'Suggestion: %s\n\n'
                .. 'Run `somewm --check` on your config for the full list.',
            info.config_path or 'unknown',
            info.line_number or 0,
            info.pattern or 'unknown',
            info.line_content or '',
            info.suggestion or 'See somewm migration guide'
        )
        naughty.notification({
            urgency = 'critical',
            title = 'Config contains X11 patterns',
            message = msg,
            timeout = 0,
        })
    end)
end
beautiful.init(os.getenv('HOME') .. '/.config/somewm/theme/theme.lua')

do
    local cairo = require('lgi').cairo
    local size = beautiful.menu_height
    local bg = beautiful.bg_normal
    local fg = beautiful.bg_focus

    local img = cairo.ImageSurface(cairo.Format.ARGB32, size, size)
    local cr = cairo.Context(img)

    cr:set_source(gears.color(fg))
    cr:rectangle(0, 0, size, size)
    cr:fill()

    cr:set_source(gears.color(bg))
    cr:move_to(size / 3, size / 3)
    cr:rel_line_to(size * 2 / 3, 0)
    cr:stroke()
    cr:move_to(0, size * 2 / 3)
    cr:rel_line_to(size * 2 / 3, 0)
    cr:stroke()
    cr:set_operator(cairo.Operator.OVER)

    beautiful.awesome_icon = img
end
-- Lockscreen (must be after beautiful.init)
require('lockscreen').init({
    clock_format = '%H:%M',
    date_format = '%a, %b %d',
    lock_screen = function()
        return awful.screen.focused()
    end,
})

require('config.runtime').setup()
require('config.screens').setup()
require('config.global_bindings').setup()
require('config.client_bindings').setup()
require('config.clients').setup()
