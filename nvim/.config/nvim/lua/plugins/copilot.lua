vim.pack.add({
    'https://github.com/zbirenbaum/copilot.lua',
})

require('copilot').setup({
    suggestion = {
        enabled = true,
        auto_trigger = false,
        keymap = {
            accept = '<M-y>',
            next = '<M-]>',
            prev = '<M-[>',
            dismiss = '<C-]>',
        },
    },
})
