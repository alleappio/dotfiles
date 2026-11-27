local awful = require('awful')
local wibox = require('wibox')
local gears = require('gears')
local beautiful = require('beautiful')

local speaker_icon = wibox.widget({
    text = '',
    font = beautiful.font,
    widget = wibox.widget.textbox,
})

local volume_text = wibox.widget({
    text = '--',
    font = beautiful.font,
    widget = wibox.widget.textbox,
})

local audio = wibox.widget({
    {
        { speaker_icon, volume_text, spacing = 6, layout = wibox.layout.fixed.horizontal },
        left = 8,
        right = 8,
        widget = wibox.container.margin,
    },
    bg = beautiful.bg_normal,
    widget = wibox.container.background,
})

local tooltip_text = 'Reading output volume'

local function display_error(message)
    speaker_icon.text = ''
    volume_text.text = '--'
    tooltip_text = message
end

local function update_volume()
    awful.spawn.easy_async_with_shell('wpctl get-volume @DEFAULT_AUDIO_SINK@', function(stdout, stderr, _, exit_code)
        if exit_code ~= 0 then
            display_error(('Unable to read output volume: %s'):format(stderr or 'wpctl failed'))
            return
        end

        local volume = tonumber(stdout:match('Volume:%s*([%d%.]+)'))
        if not volume then
            display_error('Unable to parse output volume from wpctl')
            return
        end

        local muted = stdout:match('%[MUTED%]') ~= nil
        if muted then
            speaker_icon.text = ''
        elseif volume < 0.5 then
            speaker_icon.text = ''
        else
            speaker_icon.text = ''
        end

        local percentage = math.floor(volume * 100 + 0.5)
        volume_text.text = ('%d%%'):format(percentage)
        tooltip_text = muted and ('Output muted (%d%%)'):format(percentage) or ('Output volume: %d%%'):format(percentage)
    end)
end

local function adjust_volume(amount)
    -- local adjustment = amount > 0 and ('+%d%%'):format(amount) or ('%d%%'):format(amount)
    awful.spawn.easy_async_with_shell(('wpctl set-volume @DEFAULT_AUDIO_SINK@ %s'):format(amount), function(_, stderr, _, exit_code)
        if exit_code ~= 0 then
            display_error(('Unable to change output volume: %s'):format(stderr or 'wpctl failed'))
            return
        end

        update_volume()
    end)
end

awful.tooltip({
    objects = { audio },
    timer_function = function()
        return tooltip_text
    end,
})

audio:add_button(awful.button({}, 1, function()
    awful.spawn('pavucontrol')
end))

audio:add_button(awful.button({}, 4, function()
    adjust_volume("5%+")
end))

audio:add_button(awful.button({}, 5, function()
    adjust_volume("5%-")
end))

gears.timer({
    timeout = 5,
    autostart = true,
    call_now = true,
    callback = update_volume,
})

return audio
