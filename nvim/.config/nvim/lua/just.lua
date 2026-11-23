local function call_just(opts)
    local cmd = { 'just' }
    vim.list_extend(cmd, opts.fargs)

    local out = vim.system(cmd, { text = true }):wait()
    vim.print((out.stderr or '') .. (out.stdout or ''))
end

local function get_completions(arg_lead)
        local out = vim.system({ 'just', '--summary' }, { text = true }):wait()
        if out.code ~= 0 then
            return {}
        end

        local recipes = vim.split(vim.trim(out.stdout or ''), ' ', {
            plain = true,
            trimempty = true,
        })

        return vim.tbl_filter(function(recipe)
            return vim.startswith(recipe, arg_lead)
        end, recipes)
end

vim.api.nvim_create_user_command('Just', call_just, {
    nargs = '*',
    desc = 'Call just task runner',
    complete = get_completions,
})
