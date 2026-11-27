local awful = require('awful')
local modkey = require('config.settings').modkey

local M = {}

function M.setup()
    -- Client mouse bindings registered via signal so user code can append to the
    -- defaults. The same pattern repeats below for keybindings and rules.
    client.connect_signal('request::default_mousebindings', function()
        awful.mouse.append_client_mousebindings({
            awful.button({}, 1, function(c)
                c:activate({ context = 'mouse_click' })
            end),
            awful.button({ modkey }, 1, function(c)
                c:activate({ context = 'mouse_click', action = 'mouse_move' })
            end),
            awful.button({ modkey }, 3, function(c)
                c:activate({ context = 'mouse_click', action = 'mouse_resize' })
            end),
        })
    end)

    client.connect_signal('request::default_keybindings', function()
        awful.keyboard.append_client_keybindings({
            awful.key({
                modifiers = { modkey },
                key = 'f',
                on_press = function(c)
                    c.fullscreen = not c.fullscreen
                    c:raise()
                end,
                description = 'toggle fullscreen',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey },
                key = 'c',
                on_press = function(c)
                    c:kill()
                end,
                description = 'close',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, 'Control' },
                key = 'space',
                on_press = function(c)
                    c.floating = not c.floating
                end,
                description = 'toggle floating',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, 'Control' },
                key = 'Return',
                on_press = function(c)
                    c:swap(awful.client.visible(c.screen)[1])
                end,
                description = 'move to master',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, "Shift" },
                key = 'l',
                on_press = function(c)
                    local destination = c.screen:get_next_in_direction("right")
                    if destination then c:move_to_screen(destination) end
                end,
                description = 'move to screen',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, "Shift" },
                key = 'h',
                on_press = function(c)
                    local destination = c.screen:get_next_in_direction("left")
                    if destination then c:move_to_screen(destination) end
                end,
                description = 'move to screen',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey },
                key = 't',
                on_press = function(c)
                    c.ontop = not c.ontop
                end,
                description = 'toggle keep on top',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey },
                key = ',',
                on_press = function(c)
                    c.sticky = not c.sticky
                end,
                description = 'toggle sticky (show on all tags)',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey },
                key = 'm',
                on_press = function(c)
                    c.maximized = not c.maximized
                    c:raise()
                end,
                description = '(un)maximize',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, 'Control' },
                key = 'm',
                on_press = function(c)
                    c.maximized_vertical = not c.maximized_vertical
                    c:raise()
                end,
                description = '(un)maximize vertically',
                group = 'client',
            }),
            awful.key({
                modifiers = { modkey, 'Shift' },
                key = 'm',
                on_press = function(c)
                    c.maximized_horizontal = not c.maximized_horizontal
                    c:raise()
                end,
                description = '(un)maximize horizontally',
                group = 'client',
            }),
        })
    end)
end

return M
