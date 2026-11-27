local wibox = require('wibox')
local beautiful = require('beautiful')

local separator = wibox.widget({
    text = ' |',
    font = beautiful.font,
    widget = wibox.widget.textbox,
})

return separator
