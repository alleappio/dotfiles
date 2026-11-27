-- widgets/network.lua
local awful = require('awful')
local wibox = require('wibox')
local beautiful = require('beautiful')
local gears = require('gears')

local fg = beautiful.fg_normal
local dim = beautiful.fg_minimal

-- UTF-8 encode a codepoint (LuaJIT has no utf8.char)
local function cp(n) return string.char(0xF0 + math.floor(n / 0x40000), 0x80 + math.floor(n / 0x1000) % 0x40, 0x80 + math.floor(n / 0x40) % 0x40, 0x80 + n % 0x40) end

local ICON_ETH = cp(0xF0200)
local ICON_OFF = cp(0xF092D)

local function wifi_icon(signal) -- signal: 0-100
    local tier = signal >= 75 and 4 or signal >= 50 and 3 or signal >= 25 and 2 or 1
    return cp(0xF091F + (tier - 1) * 3)
end

local script = [[
echo "WIFI:$(nmcli radio wifi)"
nmcli -t -f TYPE,STATE,CONNECTION device | sed 's/^/DEV:/'
nmcli -t -f IN-USE,SIGNAL device wifi list --rescan no 2>/dev/null | sed 's/^/AP:/'
]]

local icon = wibox.widget({ widget = wibox.widget.textbox, font = beautiful.font })
local text = wibox.widget({ widget = wibox.widget.textbox, font = beautiful.font })

local network = wibox.widget({
    icon,
    text,
    spacing = 6,
    layout = wibox.layout.fixed.horizontal,
})

local function render(state)
    local i, t
    if state.eth then
        i, t = ICON_ETH, state.eth
    elseif state.wifi then
        i, t = wifi_icon(state.signal), state.wifi
    else
        i, t = ICON_OFF, 'Disconnected'
    end
    if not state.wifi_enabled and not state.eth then t = 'off' end

    icon.markup = string.format('<span foreground="%s" font="15"> %s </span>', state.wifi_enabled and fg or dim, i)
    text.markup = string.format('<span foreground="%s">%s</span>', fg, gears.string.xml_escape(t))
end

local function poll()
    awful.spawn.easy_async_with_shell(script, function(out)
        local state = { wifi_enabled = true, signal = 0 }
        for line in out:gmatch('[^\n]+') do
            local en = line:match('^WIFI:(%a+)')
            if en then state.wifi_enabled = (en == 'enabled') end

            local typ, st, name = line:match('^DEV:([^:]+):([^:]+):(.*)$')
            if typ and st:find('^connected') then
                name = name:gsub('\\:', ':')
                if typ == 'ethernet' then
                    state.eth = name
                elseif typ == 'wifi' then
                    state.wifi = name
                end
            end

            local sig = line:match('^AP:%*:(%d+)')
            if sig then state.signal = tonumber(sig) end
        end
        render(state)
    end)
end

gears.timer({
    timeout = 5,
    autostart = true,
    call_now = true,
    callback = poll,
})

network:buttons(gears.table.join(awful.button({}, 1, function() awful.spawn('kitty --class nmtui nmtui') end)))

return network
