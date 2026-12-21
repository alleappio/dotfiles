local M = {}

local naughty = require('naughty')
local awful = require('awful')
local themes = {}

local function pick_theme(theme)
    naughty.notification({title = "theme", message = "Applying theme " .. theme})
    awful.spawn.easy_async(
        {os.getenv('HOME') .. '/dotfiles/theme_gen/theme_generator.py', theme, '--apply'},
        function(stdout, stderr, reason, exit_code)
            if exit_code ~= 0 then
                naughty.notification({title = "theme error", message = stderr})
                return
            end
            awesome.restart()
        end
    )
end

local function load_themes_from_fs()
    local result = {}
    local p = io.popen('ls /home/alle/dotfiles/theme_gen/themes/')
    if not p then return result end
    for theme in p:lines() do
        local name = theme:gsub('%.toml$', '')
        table.insert(result, name)
    end
    p:close()
    return result
end


function M.get_themes()
    if #themes == 0 then
        themes = load_themes_from_fs()
    end
    for i, entry in ipairs(themes) do
        themes[i] = {entry, function() pick_theme(entry) end}
    end
    return themes
end

return M
