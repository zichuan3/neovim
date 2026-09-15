-- Folding setup (keep your settings)
vim.o.foldcolumn = "0"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.o.foldmethod = "expr"
vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]
vim.o.foldexpr = "v:lua.custom_foldexpr()"

-- 有无 TS parser：不能用 pcall(vim.treesitter.get_parser) 判断——parser 惰性加载，缺 parser 也返回成功。
-- 直接查 runtimepath 里是否存在对应的 parser 库文件（内置 parser 在 lib/nvim/parser，TSInstall 的在 data/site/parser）
local parser_ok = {} -- bufnr -> boolean

function _G.has_ts_parser(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  local cached = parser_ok[buf]
  if cached ~= nil then
    return cached
  end
  local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
  local ok = lang ~= nil and #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", true) > 0
  parser_ok[buf] = ok
  vim.api.nvim_create_autocmd({ "BufUnload", "FileType" }, {
    buffer = buf,
    once = true,
    callback = function()
      parser_ok[buf] = nil
    end,
  })
  return ok
end

-- 邻近非空行的缩进（用于判断块的开/闭），dir = 1 向后，-1 向前
local function near_indent(lnum, dir)
  local total = vim.api.nvim_buf_line_count(0)
  local i = lnum + dir
  while i >= 1 and i <= total do
    local line = vim.fn.getline(i)
    if not line:match("^%s*$") then
      return vim.fn.indent(i)
    end
    i = i + dir
  end
  return 0
end

-- ">1" / "<2" 这类特殊形式取其中的数字
local function level_num(v)
  if type(v) == "number" then
    return v
  end
  return tonumber(v:match("%d+")) or 0
end

-- 无 parser 时的缩进折叠，尽量贴近语法结构：
--   空行            → 取前后非空行级别的较低者（避免把块切断）
--   闭括号行         → "<N"（结束上一级 fold，本行是它的末行）
--   开块行（下一行更深）→ ">N"（本行开启 fold 并属于它）
--   其他            → 自身缩进级
local function indent_level(lnum)
  local line = vim.fn.getline(lnum)
  local total = vim.api.nvim_buf_line_count(0)
  if line:match("^%s*$") then
    -- 空行：取前后非空行级别的较低者（Vim 对 foldexpr 返回 -1 的语义），避免把块切断
    local prev, next
    for i = lnum - 1, 1, -1 do
      if not vim.fn.getline(i):match("^%s*$") then
        prev = level_num(indent_level(i))
        break
      end
    end
    for i = lnum + 1, total do
      if not vim.fn.getline(i):match("^%s*$") then
        next = level_num(indent_level(i))
        break
      end
    end
    if prev and next then
      return math.min(prev, next)
    end
    return prev or next or 0
  end
  local sw = vim.bo.shiftwidth
  if sw == 0 then
    sw = vim.bo.tabstop
  end
  local indent = vim.fn.indent(lnum)
  local cur = math.floor(indent / sw)

  if line:match("^%s*[%]%)}]") or line:match("^%s*<%/") then
    -- 只有确实关掉一个更深的块时才标记结束，避免凭空截断
    if near_indent(lnum, -1) > indent then
      return "<" .. (cur + 1)
    end
    return cur
  end
  if near_indent(lnum, 1) > indent then
    return ">" .. (cur + 1)
  end
  return cur
end

-- 有 parser 走 TS 语法折叠；没有（如未装 parser 的 js/ts）退回缩进折叠
function _G.custom_foldexpr()
  if has_ts_parser() then
    return vim.treesitter.foldexpr()
  end
  return indent_level(vim.v.lnum)
end

-- Optimized custom foldtext with correct TS highlighting
_G.custom_foldtext = function()
  local start_lnum = vim.v.foldstart          -- 1-based
  local end_lnum = vim.v.foldend
  local line_count = end_lnum - start_lnum    -- number of folded lines

  local start_line = vim.fn.getline(start_lnum)
  start_line = start_line:gsub("\t", string.rep(" ", vim.o.tabstop))

  -- 无 parser（foldexpr 走缩进折叠）时不做 TS 查询
  if not has_ts_parser() then
    return { { start_line, "@text" }, { " ... ↙ " .. line_count .. " lines", "Comment" } }
  end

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
