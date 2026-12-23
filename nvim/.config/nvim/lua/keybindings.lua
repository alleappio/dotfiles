local terminal_emulator = require('terminal_emulator')
local fzf = require('fzf-lua')

vim.keymap.set('n', '<C-l>', vim.cmd.bnext, { desc = 'next buffer' })
vim.keymap.set('n', '<C-h>', vim.cmd.bprevious, { desc = 'previous buffer' })
vim.keymap.set('n', '<C-c>', vim.cmd.bd, { desc = 'kill buffer' })

-- Tabline navigation and close
vim.keymap.set('n', '<leader>tn', vim.cmd.tabnew, { desc = 'Tab: new tab' })
vim.keymap.set('n', '<leader>tc', vim.cmd.tabclose, { desc = 'Tab: new tab' })
vim.keymap.set('n', '<leader>tN', function()
    vim.cmd.tabnew()
    fzf.files()
end, { desc = 'Tab: new tab with fzf' })

-- Copilot
vim.keymap.set('n', '<leader>cs', '<cmd>Copilot suggestion toggle_auto_trigger<CR>', { desc = 'Disable copilot suggestions' })
vim.keymap.set('n', '<leader>cp', '<cmd>Copilot panel toggle<CR>', { desc = 'Disable copilot suggestions' })

-- File explorer
vim.keymap.set('n', '<leader>e', function(...)
    toggleFyler()
end, { desc = 'open fyler' })

-- Fzf stuff
vim.keymap.set('n', '<leader>ff', fzf.files, { desc = 'Fzf: Find file' })
vim.keymap.set('n', '<leader>fg', fzf.live_grep, { desc = 'Fzf: Live grep' })
vim.keymap.set('n', '<leader>fk', fzf.keymaps, { desc = 'Fzf: Find keymaps' })
vim.keymap.set('n', '<leader>fb', fzf.buffers, { desc = 'Fzf: Find buffers' })
vim.keymap.set('n', '<leader>fh', fzf.helptags, { desc = 'Fzf: Help tags' })

-- git stuff
vim.keymap.set('n', '<leader>g+', '<cmd>Gitsigns stage_hunk<cr>', { desc = 'Git: stage current hunk' })
vim.keymap.set('n', '<leader>g-', '<cmd>Gitsigns undo_stage_hunk<cr>', { desc = 'Git: unstage current hunk' })
vim.keymap.set('n', '<leader>gg', toggleNeogit, { desc = 'Git: preview current hunk' })
vim.keymap.set('n', '<leader>gp', '<cmd>Gitsigns preview_hunk<cr>', { desc = 'Git: preview current hunk' })
vim.keymap.set('n', '<leader>gq', '<cmd>Gitsigns setqflist<cr>', { desc = 'Git: put hunks in quickfix list' })
vim.keymap.set('n', '<leader>gr', '<cmd>Gitsigns reset_hunk<cr>', { desc = 'Git: reset current hunk' })

-- lsp actions
vim.keymap.set('n', 'grc', vim.diagnostic.open_float, { desc = 'Lsp: lsp diagnostics' })
vim.keymap.set('n', 'grd', vim.lsp.buf.definition, { desc = 'Lsp: lsp definition' })
vim.keymap.set('n', 'grf', function()
    vim.lsp.buf.format()
end, { desc = 'Lsp: lsp format code' })
vim.keymap.set('n', 'grh', vim.lsp.buf.hover, { desc = 'Lsp: lsp hover' })
vim.keymap.set('n', 'grw', vim.lsp.buf.add_workspace_folder, { desc = 'Lsp: lsp add workspace folder' })

-- Quickfix keybindings
vim.keymap.set('n', '<leader>qc', '<cmd>cclose<cr>', { desc = 'Quickfix: Close quickfix' })
vim.keymap.set('n', '<C-j>', '<cmd>cnext<cr>', { desc = 'Quickfix: Next quickfix entry' })
vim.keymap.set('n', '<C-k>', '<cmd>cprev<cr>', { desc = 'Quickfix: Prev quickfix entry' })
vim.keymap.set('n', '<leader>qo', '<cmd>copen<cr>', { desc = 'Quickfix: Open quickfix' })

-- terminal stuff
vim.keymap.set({ 'n', 't' }, '<leader>tt', terminal_emulator.toggle_split_terminal, { desc = 'Terminal: Open split terminal' })
vim.keymap.set({ 'n', 't' }, '<leader>tf', terminal_emulator.toggle_full_screen_terminal, { desc = 'Terminal: Open terminal fullscreen' })
vim.keymap.set('t', '<esc><esc>', '<c-\\><c-n>', { desc = 'Terminal: Go into normal mode from terminal' })


-- others

-- subsitute under cursor
vim.keymap.set("n", "<leader>s", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])

-- undotree
vim.keymap.set('n', '<leader>u', '<cmd>Undotree<cr>', { desc = 'Undotree' })

-- restart
vim.keymap.set('n', '<leader>r', '<cmd>restart<cr>', { desc = 'Restart neovim' })

-- whitespaces
vim.keymap.set('n', '<leader>w', MiniTrailspace.trim, { desc = 'trail whitespaces' })

-- Clear search highlights and multicursors on <Esc>
vim.keymap.set('n', '<Esc><Esc>', function()
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
    vim.cmd('nohlsearch')
end, {desc = 'clear multicursors'})

