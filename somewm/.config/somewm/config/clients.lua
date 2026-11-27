local awful = require('awful')
local wibox = require('wibox')
local beautiful = require('beautiful')
local ruled = require('ruled')
local naughty = require('naughty')
local dpi = beautiful.xresources.apply_dpi

local M = {}

local client_to_tag = {
    { tag = '1', id = 'terminal', class = { 'kitty' }, auto_focus = true },
    { tag = '2', id = 'browser', class = { 'firefox', 'librewolf', 'qutebrowser' }, auto_focus = false },
    { tag = '3', id = 'printing and modelling', class = { 'BambuStudio', 'orca-slicer', 'gimp' }, auto_focus = false },
    { tag = '4', id = 'social', class = { 'org.telegram.desktop', 'cinny' }, auto_focus = false },
    { tag = '5', id = 'gaming', class = { 'lutris', 'Minecraft*', 'org.polymc.PolyMC' }, auto_focus = false },
    { tag = '8', id = 'media', class = { 'Spotify' }, auto_focus = false },
    { tag = '9', id = 'visualization', class = { 'rviz2', 'Plotjuggler' }, auto_focus = false },
}

function M.setup()
    -- Rules
    -- Client rules are appended via signal. `rule`/`rule_any` matches client
    -- properties; `properties` is the defaults table applied on match.
    ruled.client.connect_signal('request::rules', function()
        -- All clients match this rule.
        ruled.client.append_rule({
            id = 'global',
            rule = {},
            properties = {
                focus = awful.client.focus.filter,
                raise = true,
                screen = awful.screen.preferred,
                placement = awful.placement.no_overlap + awful.placement.no_offscreen,
            },
        })

        -- Floating clients
        ruled.client.append_rule({
            id = 'floating',
            rule_any = {
                instance = { 'pinentry' },
                class = { 'Blueman-manager', 'Gpick' },
                role = { 'pop-up' },
            },
            properties = { floating = true },
        })

        for _, client_group in ipairs(client_to_tag) do
            if client_group.class and #client_group.class > 0 then
                local auto_focus = client_group.auto_focus == true
                ruled.client.append_rule({
                    id = client_group.id,
                    rule_any = { class = client_group.class },
                    properties = {
                        tag = client_group.tag,
                        switchtotag = auto_focus,
                        focus = auto_focus,
                    },
                })
            end
        end

        -- Titlebars on normal clients and dialogs
        ruled.client.append_rule({
            id = 'titlebars',
            rule_any = { type = { 'normal', 'dialog' } },
            properties = { titlebars_enabled = false },
        })
    end)

    -- Titlebars
    client.connect_signal('request::titlebars', function(c)
        local buttons = {
            awful.button({}, 1, function() c:activate({ context = 'titlebar', action = 'mouse_move' }) end),
            awful.button({}, 3, function() c:activate({ context = 'titlebar', action = 'mouse_resize' }) end),
        }

        awful.titlebar(c).widget = {
            {
                {
                    awful.titlebar.widget.iconwidget(c),
                    left = dpi(6),
                    widget = wibox.container.margin,
                },
                buttons = buttons,
                layout = wibox.layout.fixed.horizontal,
            },
            {
                {
                    halign = 'center',
                    widget = awful.titlebar.widget.titlewidget(c),
                },
                buttons = buttons,
                layout = wibox.layout.flex.horizontal,
            },
            {
                awful.titlebar.widget.floatingbutton(c),
                awful.titlebar.widget.maximizedbutton(c),
                awful.titlebar.widget.closebutton(c),
                layout = wibox.layout.fixed.horizontal(),
            },
            layout = wibox.layout.align.horizontal,
        }
    end)

    -- Notifications
    -- Notification rules use the same append-via-signal pattern as client rules.
    -- Match on app_name/title/urgency/category, set bg/fg/timeout/ignore/etc.
    ruled.notification.connect_signal(
        'request::rules',
        function()
            ruled.notification.append_rule({
                rule = {},
                properties = {
                    screen = awful.screen.preferred,
                    implicit_timeout = 5,
                },
            })
        end
    )

    naughty.connect_signal('request::display', function(n) naughty.layout.box({ notification = n }) end)

    -- Sloppy focus (focus follows mouse)
    client.connect_signal('mouse::enter', function(c) c:activate({ context = 'mouse_enter', raise = false }) end)
end

return M
