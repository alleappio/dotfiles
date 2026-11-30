local awful = require('awful')
local naughty = require('naughty')
local searchable_menu = require('modules.searchable_menu')

local passwords = {}
local pass_menu = nil
local store = os.getenv('PASSWORD_STORE_DIR') or (os.getenv('HOME') .. '/.password-store')

local function q(s) return "'" .. s:gsub("'", "'\\''") .. "'" end

local function choice_callback(name)
    if name == '' then return end
    awful.spawn.with_shell('pass show -c ' .. q(name) .. ' 2>/dev/null')
end

local M = {}

function M.load_passwords_from_fs()
    local cmd = string.format("cd %s && find . -name '*.gpg' | sed 's|^\\./||; s|\\.gpg$||' | sort", q(store))

    awful.spawn.easy_async_with_shell(cmd, function(out)
        local loaded = {}
        for line in out:gmatch('[^\n]+') do
            loaded[#loaded + 1] = line
        end
        passwords = loaded
        pass_menu = nil
    end)
end

function M.passmenu()
    if #passwords == 0 then
        naughty.notification({ title = 'Password store', message = 'No passwords loaded' })
        return
    end

    if not pass_menu then
        local items = {}
        for _, name in ipairs(passwords) do
            items[#items + 1] = { name, function() choice_callback(name) end }
        end
        pass_menu = searchable_menu({ items = items, prompt = 'pass: ', max_rows = 15 })
    end

    pass_menu:show()
end

return M
