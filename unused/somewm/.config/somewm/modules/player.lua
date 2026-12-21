local awful = require('awful')

local function callback(operation)
    cmd = 'playerctl ' .. operation
    awful.spawn.easy_async_with_shell(cmd)
end

local function name_with_callback(operation)
    return { operation, function() callback(operation) end }
end
local M = {}
function M.playermenu()
    return {
        name_with_callback('play-pause'),
        name_with_callback('next'),
        name_with_callback('previous'),
    }
end
return M
