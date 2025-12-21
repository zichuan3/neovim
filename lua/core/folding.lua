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
  local current_text = ""
  local current_hl = nil

  -- Process each character
  for i = 1, #start_line do
    local char = start_line:sub(i, i)
    local captures = vim.treesitter.get_captures_at_pos(0, start_lnum - 1, i - 1)  -- 0-based

    local new_hl = "@text"  -- default
    if #captures > 0 then
      -- Use the HIGHEST priority capture (first in list)
      new_hl = "@" .. captures[1].capture
    end

    -- Flush when highlight changes
    if new_hl ~= current_hl then
      if current_text ~= "" then
        table.insert(result, { current_text, current_hl })
      end
      current_text = char
      current_hl = new_hl
    else
      current_text = current_text .. char
    end
  end

  -- Flush remaining
  if current_text ~= "" then
    table.insert(result, { current_text, current_hl })
  end

  -- Append fold info with standard highlight
  table.insert(result, { " ... ↙ " .. line_count .. " lines", "Comment" })

  return result
end

vim.opt.foldtext = "v:lua.custom_foldtext()"

-- Optional: toggle fold
vim.keymap.set("n", "<CR>", "za", { desc = "Toggle fold" })

