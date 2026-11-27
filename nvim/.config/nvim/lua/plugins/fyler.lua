vim.pack.add({ 'https://github.com/FylerOrg/fyler.nvim' })

local fyler = require('fyler')

fyler.setup({
    auto_confirm_simple_mutation = true,
    extensions = {
        git = { enabled = true },
    },
    integrations = {
        icon = 'mini_icons',
    },
    win_opts = {
        relativenumber = true,
    },
    kind = 'split_left_most',
    kind_presets = {
        split_left_most = { width = '20%' },
    },
    ui = { hidden_items = { switches = {} } },
})

function toggleFyler()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == 'fyler_finder' then
            vim.api.nvim_buf_delete(buf, { unload = true })
            return
        end
    end
    fyler.open()
end
