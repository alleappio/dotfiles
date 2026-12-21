local gears = require('gears')
local awful = require('awful')
local wibox = require('wibox')
local beautiful = require('beautiful')
local dpi = beautiful.xresources.apply_dpi

local M = {}

function M.setup()
    -- Keyboard layout / xkb options (somewm-side, no setxkbmap needed).
    awful.input.xkb_layout = 'it'
        -- awful.input.xkb_layout = 'us'
    awful.input.tap_to_click = 1
    awful.input.rules = {
        { rule = { type = 'touchpad' }, properties = { natural_scrolling = 1, tap_to_click = 1 } },
        { rule = { type = 'pointer' }, properties = { natural_scrolling = 0, accel_profile = 'flat' } },
    }

    -- Per-monitor fractional scaling.
    output.connect_signal('added', function(o)
        if o.name:match('^HDMI') then o.position = { x = 0, y = 0 } end
        if o.name:match('^DP') then
            o.mode = { width = 1920, height = 1080 }
            o.position = { x = 1920, y = 0 }
        end
    end)

    -- Disable the built-in panel while the lid is closed.
    awesome.connect_signal('switch::toggle', function(event)
        if event.type == 'lid' then
            local panel = output.get_by_name('eDP-1')
            if panel and panel.valid then panel.enabled = event.state ~= 'on' end
        end
    end)

    -- Autostart (idempotent across reloads). somewm provides notifications and
    -- wallpapers natively, so don't run mako/swaybg/dunst.
    -- awful.spawn.once("nm-applet")        -- network tray
    -- awful.spawn.once("blueman-applet")   -- bluetooth tray
    -- awful.spawn.once("udiskie --tray")   -- auto-mount removable drives

    -- Auto-lock after N seconds of idle.
    awesome.set_idle_timeout('auto-lock', 300, function() awesome.lock() end)

    -- Inhibit idle while presenting / watching a long video. Combines with
    -- protocol-level inhibitors (mpv, browsers); see awesome.idle_inhibited
    -- for the OR'd state.
    -- awful.keyboard.append_global_keybindings({ awful.key {
    --     modifiers = { modkey, "Shift" }, key = "i",
    --     on_press = function() awesome.idle_inhibit = not awesome.idle_inhibit end,
    --     description = "toggle idle inhibit", group = "awesome",
    -- } })

    -- Custom IPC commands. After reload, callable as:
    --   somewm-client run focused-tag
    -- awful.ipc.register("focused-tag", function()
    --     local t = awful.screen.focused().selected_tag
    --     return t and t.name or ""
    -- end)

    -- Layouts
    -- Signal-driven layout registration. Fires once at startup; config code appends
    -- to the layouts list so multiple chunks (defaults + user additions) can compose.
    tag.connect_signal(
        'request::default_layouts',
        function()
            awful.layout.append_default_layouts({
                awful.layout.suit.max,
                awful.layout.suit.fair,
                awful.layout.suit.tile,
                awful.layout.suit.corner.nw,
                awful.layout.suit.spiral,
                awful.layout.suit.spiral.dwindle,
                awful.layout.suit.magnifier,
            })
        end
    )

    -- Wallpaper
    screen.connect_signal('request::wallpaper', function(s)
        if beautiful.wallpaper then
            local surf = gears.surface.load_uncached(beautiful.wallpaper)
            local iw, ih = gears.surface.get_size(surf)
            local sw, sh = s.geometry.width, s.geometry.height
            -- "cover": scale so the image fills the screen in both directions
            local scale = math.max(sw / iw, sh / ih)

            awful.wallpaper({
                screen = s,
                widget = {
                    {
                        image = surf,
                        forced_width = math.ceil(iw * scale),
                        forced_height = math.ceil(ih * scale),
                        widget = wibox.widget.imagebox,
                    },
                    valign = 'center',
                    halign = 'center',
                    content_fill_horizontal = false,
                    content_fill_vertical = false,
                    widget = wibox.container.place,
                },
            })
        else
            awful.wallpaper({ screen = s, bg = beautiful.bg_normal })
        end
    end)
end

return M
