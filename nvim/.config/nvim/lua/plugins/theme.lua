vim.pack.add({
    {
        src="https://github.com/blazkowolf/gruber-darker.nvim",
        name="gruber-darker"
    }
})

vim.api.nvim_set_hl(0, 'MiniStatuslineModeNormal', { link = 'MiniHipatternsHack' })

vim.cmd.colorscheme("gruber-darker")


