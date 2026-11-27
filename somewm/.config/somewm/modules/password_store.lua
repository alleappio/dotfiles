local awful = require('awful')
local naughty = require('naughty')
local passwords = {}
local store = os.getenv('PASSWORD_STORE_DIR') or (os.getenv('HOME') .. '/.password-store')

local function q(s) return "'" .. s:gsub("'", "'\\''") .. "'" end

local function choice_callback(name)
    if name == '' then return end
    awful.spawn.with_shell('pass show -c ' .. q(name) .. ' 2>/dev/null')
end

local function comp_callback(text, pos, n) return awful.completion.generic(text, pos, n, passwords) end

local M = {}

function M.load_passwords_from_fs()
    local cmd = string.format("cd %s && find . -name '*.gpg' | sed 's|^\\./||; s|\\.gpg$||' | sort", q(store))

    awful.spawn.easy_async_with_shell(cmd, function(out)
        for line in out:gmatch('[^\n]+') do
            passwords[#passwords + 1] = line
        end
    end)
end

function M.passmenu()
    awful.prompt.run({
        prompt = 'pass: ',
        textbox = awful.screen.focused().mypromptbox.widget,
        completion_callback = comp_callback,
        exe_callback = choice_callback,
    })
end

return M
