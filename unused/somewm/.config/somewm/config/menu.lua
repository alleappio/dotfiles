local awful = require('awful')
local beautiful = require('beautiful')
local hotkeys_popup = require('awful.hotkeys_popup')
local menubar = require('menubar')
local settings = require('config.settings')
local naughty = require('naughty')
local theme_picker = require('modules.theme_picker')
local password_store = require('modules.password_store')
local player = require('modules.player')
local vpn = require('modules.vpn')

local terminal = settings.terminal
password_store.load_passwords_from_fs()

local function todo(msg) naughty.notification({ message = msg }) end

local system_items = {
    { 'restart', awesome.restart },
    { 'lock', function() awesome.lock() end },
    { 'quit', function() awesome.quit() end },
    { 'reboot', function() awful.spawn('systemctl reboot') end },
    { 'poweroff', function() awful.spawn('poweroff') end },
}

local player_items = player.playermenu()

local menu_items = {
    { 'audio', function() awful.spawn('pavucontrol') end },
    { 'Change theme', theme_picker.get_themes() },
    { 'Files', function() awful.spawn('nautilus') end },
    { 'htop', function() awful.spawn('kitty htop') end },
    { 'nmtui', function() awful.spawn('kitty nmtui') end },
    { 'Password store', function() password_store.passmenu() end },
    { 'Player', player_items },
    { 'Vpn', function() vpn.vpn_toggle() end },
    { 'system', system_items },
}

menubar.utils.terminal = terminal

-- local chosen_menu = awful.menu
local chosen_menu = require("modules.searchable_menu")
local main_menu = chosen_menu({ items = menu_items })
main_menu.system_menu = chosen_menu({ items = system_items })
main_menu.player_menu = chosen_menu({ items = player_items })

return main_menu
