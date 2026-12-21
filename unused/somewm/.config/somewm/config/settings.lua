local terminal = 'kitty /home/alle/.config/tmux/home.sh'
local editor = os.getenv('EDITOR') or 'nvim'

return {
    terminal = terminal,
    editor = editor,
    editor_cmd = terminal .. ' -e ' .. editor,
    modkey = 'Mod4',
}
