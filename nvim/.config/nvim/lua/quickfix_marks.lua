function marks_browser()
    local items = {}

    local function add(m, bufnr)
        local name = m.mark:sub(2)
        local file = bufnr and vim.api.nvim_buf_get_name(bufnr) or m.file
        local lnum = m.pos[2]
        local ok, lines = pcall(vim.fn.readfile, vim.fn.expand(file))
        table.insert(items, {
            filename = vim.fn.expand(file),
            lnum = lnum,
            col = m.pos[3],
            text = name .. '  ' .. ((ok and lines[lnum]) or ''):gsub('^%s+', ''),
            user_data = { mark = name },
        })
    end

    for _, m in ipairs(vim.fn.getmarklist()) do
        if m.mark:match("^'[A-Z]$") then
            add(m)
        end
    end

    local action = vim.fn.getqflist({ title = 0 }).title == 'Marks' and 'r' or ' '
    vim.fn.setqflist({}, action, { title = 'Marks', items = items })
    vim.cmd('copen')
end

vim.keymap.set('n', '<leader>qm', marks_browser, { desc = 'Marks browser (quickfix)' })

