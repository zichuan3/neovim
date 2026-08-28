-- Folding setup (keep your settings)
vim.o.foldcolumn = "0"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.o.foldmethod = "expr"
vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- Optimized custom foldtext with correct TS highlighting
_G.custom_foldtext = function()
  local start_lnum = vim.v.foldstart          -- 1-based
  local end_lnum = vim.v.foldend
  local line_count = end_lnum - start_lnum    -- number of folded lines

  local start_line = vim.fn.getline(start_lnum)
  start_line = start_line:gsub("\t", string.rep(" ", vim.o.tabstop))

  local result = {}

  -- 按捕获段处理：每段只查询一次 treesitter，而非逐字符（大文件折叠性能关键）
  local row = start_lnum - 1 -- 0-based
  local len = #start_line
  local col = 1 -- 1-based Lua 字符串位置
  while col <= len do
    local captures = vim.treesitter.get_captures_at_pos(0, row, col - 1)
    local new_hl = "@text" -- 默认高亮
    local seg_end = len

    if #captures > 0 then
      -- 使用最高优先级捕获（列表第一个），并利用其 range 跳过整段
      new_hl = "@" .. captures[1].capture
      local _, _, end_row, end_col = unpack(captures[1].range)
      if end_row == row then
        seg_end = math.min(end_col, len)
      end
    else
      -- 无捕获（如空白）：跳到下一个非空白字符，空白段用默认高亮
      local next_nonspace = start_line:find("%S", col)
      seg_end = (next_nonspace and next_nonspace - 1) or len
    end
    if seg_end < col then
      seg_end = col -- 保证推进，防止零宽捕获死循环
    end

    local seg = start_line:sub(col, seg_end)
    if result[#result] and result[#result][2] == new_hl then
      -- 与上一段高亮相同则合并
      result[#result][1] = result[#result][1] .. seg
    else
      table.insert(result, { seg, new_hl })
    end
    col = seg_end + 1
  end

  -- Append fold info with standard highlight
  table.insert(result, { " ... ↙ " .. line_count .. " lines", "Comment" })

  return result
end

vim.opt.foldtext = "v:lua.custom_foldtext()"

-- Optional: toggle fold
vim.keymap.set("n", "<CR>", "za", { desc = "Toggle fold" })
