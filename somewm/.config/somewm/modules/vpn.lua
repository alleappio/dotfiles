local awful = require('awful')
local naughty = require('naughty')

local M = {}

function M.vpn_toggle()
    awful.spawn.easy_async_with_shell([[tailscale status --json | grep -q '"BackendState": "Running"']], function(_, _, _, code)
        local action = (code == 0) and 'down' or 'up'
        awful.spawn.easy_async(
            { 'tailscale', action },
            function(_, err, _, rc)
                naughty.notification({
                    title = 'VPN',
                    text = (rc == 0) and ('VPN ' .. action) or ('Failed: ' .. err),
                })
            end
        )
    end)
end

return M
