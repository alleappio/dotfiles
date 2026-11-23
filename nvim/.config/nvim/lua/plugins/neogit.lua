vim.pack.add({
    'https://github.com/NeogitOrg/neogit',
})

local neogit = require('neogit')

neogit.setup({
    kind = 'split_below_all',
    commit_editor = { kind = 'split' },
    commit_select_view = { kind = 'split' },
    log_view = { kind = 'split' },
    reflog_view = { kind = 'split' },
    refs_view = { kind = 'split' },
    stash = { kind = 'split' },
    commit_view = { kind = 'vsplit' },
    popup = { kind = 'split' },
})

function toggleNeogit()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == 'NeogitStatus' then
            vim.api.nvim_win_close(win, true)
            return
        end
    end
    neogit.open()
end
