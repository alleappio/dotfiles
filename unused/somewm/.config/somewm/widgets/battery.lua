local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")

local fg = beautiful.fg_normal
local green = beautiful.bg_ok
local yellow = beautiful.bg_warning
local red = beautiful.bg_urgent

-- Encode a BMP/supplementary codepoint as UTF-8 (Lua 5.1 compatible)
local function cp(n)
    if n < 0x10000 then
        return string.char(
            0xE0 + math.floor(n / 0x1000),
            0x80 + math.floor(n / 0x40) % 0x40,
            0x80 + n % 0x40)
    end
    return string.char(
        0xF0 + math.floor(n / 0x40000),
        0x80 + math.floor(n / 0x1000) % 0x40,
        0x80 + math.floor(n / 0x40) % 0x40,
        0x80 + n % 0x40)
end

local function get_icon(level, charging)
    if charging then return cp(0xF1E6) end
    if level >= 100 then return cp(0xF0079) end
    if level <= 10 then return cp(0xF0083) end
    return cp(0xF007A + math.floor(level / 10) - 1)
end

local icon = wibox.widget({ widget = wibox.widget.textbox, font = beautiful.font })
local text = wibox.widget({ widget = wibox.widget.textbox, font = beautiful.font })

local battery = wibox.widget({
    icon,
    text,
    spacing = 6,
    visible = false,
    layout = wibox.layout.fixed.horizontal,
})

-- first battery found: "<capacity> <status>"
local cmd = [[
for b in /sys/class/power_supply/BAT*; do
    [ -r "$b/capacity" ] && echo "$(cat "$b/capacity") $(cat "$b/status")" && break
done
]]

awful.widget.watch({ "sh", "-c", cmd }, 30, function(_, stdout)
    local level, status = stdout:match("^(%d+)%s+(%S[^\n]*)")
    if not level then
        battery.visible = false -- no battery (desktop)
        return
    end

    level = tonumber(level)
    local charging = status == "Charging"
    local color = charging and green
        or level <= 15 and red
        or level <= 30 and yellow
        or fg

    icon.markup = string.format('<span foreground="%s"> %s </span>',
        color, get_icon(level, charging))
    text.markup = string.format('<span foreground="%s">%d%%</span>', color, level)
    battery.visible = true
end)

return battery
