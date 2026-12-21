local awful = require('awful')
local wibox = require('wibox')
local gmath = require('gears.math')
local gtable = require('gears.table')

local M = {}

local function fuzzy_score(needle, hay)
    if needle == '' then return 0 end
    needle, hay = needle:lower(), hay:lower()
    local pos, score, prev = 1, 0, 0
    for i = 1, #needle do
        local idx = hay:find(needle:sub(i, i), pos, true)
        if not idx then return nil end
        local boundary = idx == 1 or hay:sub(idx - 1, idx - 1):match('[%s/_%-]') ~= nil
        score = score + (idx == prev + 1 and 2 or 1) + (boundary and 2 or 0) - (idx - pos) * 0.1
        pos, prev = idx + 1, idx
    end
    return score
end

function M.new(args, parent)
    args = args or {}

    local m = awful.menu.new(args, parent)
    local all_items = gtable.clone(m.items, false)
    local orig_show, orig_hide, orig_exec = m.show, m.hide, m.exec
    local prompt_active, last_query = false, nil

    local search_tb = wibox.widget({ widget = wibox.widget.textbox, font = m.theme.font })
    m.wibox:set_widget({
        layout = wibox.layout.fixed.vertical,
        forced_width = m.theme.width,
        { widget = wibox.container.margin, left = 6, right = 6, top = 3, bottom = 3, search_tb },
        m.layout,
    })

    local function filter(query, force)
        if not force and query == last_query then return end
        last_query = query
        if m.sel then
            m:item_leave(m.sel)
            m.sel = nil
        end
        if m.active_child then
            m.active_child:hide()
            m.active_child = nil
        end
        m.child = {}

        local scored = {}
        for i, item in ipairs(all_items) do
            local score = fuzzy_score(query, item.label.text or '')
            if score then scored[#scored + 1] = { item = item, score = score, order = i } end
        end
        if query ~= '' then
            table.sort(scored, function(a, b)
                if a.score ~= b.score then return a.score > b.score end
                return a.order < b.order
            end)
        end

        m.layout:reset()
        m.items = {}
        local limit = args.max_rows or #scored
        for i = 1, math.min(#scored, limit) do
            local entry = scored[i]
            m.items[#m.items + 1] = entry.item
            m.layout:add(entry.item._background)
        end
        if #m.items > 0 then m:item_enter(1) end
    end

    function m:exec(num, exec_opts)
        local item = self.items[num]
        if prompt_active and item and type(item.cmd) ~= 'table' then
            prompt_active = false
            awful.keygrabber.stop()
        end
        return orig_exec(self, num, exec_opts)
    end

    function m:show(show_args)
        if self.wibox.visible then return end
        filter('', true)
        orig_show(self, show_args)
        awful.keygrabber.stop(self._keygrabber)

        prompt_active = true
        awful.prompt.run({
            prompt = args.prompt or '> ',
            textbox = search_tb,
            font = m.theme.font,
            bg_cursor = m.theme.fg_normal,
            changed_callback = filter,
            keypressed_callback = function(mod, key)
                if key == 'Up' or (mod.Control and (key == 'p' or key == 'k')) then
                    if #m.items > 0 then m:item_enter(gmath.cycle(#m.items, (m.sel or 1) - 1)) end
                    return true
                elseif key == 'Down' or key == 'Tab' or (mod.Control and (key == 'n' or key == 'j')) then
                    if #m.items > 0 then m:item_enter(gmath.cycle(#m.items, (m.sel or 0) + 1)) end
                    return true
                elseif (key == 'Right' or key == 'Return' or key == 'KP_Enter') and m.sel and m.items[m.sel] and type(m.items[m.sel].cmd) == 'table' then
                    m:exec(m.sel)
                    return true
                end
            end,
            exe_callback = function()
                prompt_active = false
                if m.sel then m:exec(m.sel, { exec = true }) end
            end,
            done_callback = function()
                prompt_active = false
                if m.wibox.visible then orig_hide(m) end
            end,
        })
    end

    function m:hide()
        if prompt_active then
            prompt_active = false
            awful.keygrabber.stop()
        end
        return orig_hide(self)
    end

    return m
end

return setmetatable(M, { __call = function(_, ...) return M.new(...) end })
