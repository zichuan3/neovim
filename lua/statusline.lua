-- 原生 statusline，替代 lualine.nvim
-- 显示：mode / Git 分支 / 文件名 / 诊断 / 类型 / 编码 / 行列进度

local M = {}

local mode_map = {
  n = "NORMAL", i = "INSERT", v = "VISUAL", V = "V-LINE", ["^V"] = "V-BLOCK",
  c = "CMD", R = "REPLACE", r = "PROMPT", t = "TERM", ["!"] = "SHELL",
}

-- Git 分支：每个 buffer 只查一次，缓存到 vim.b
local function get_branch()
  local bufnr = vim.api.nvim_get_current_buf()
  if vim.b[bufnr].git_branch ~= nil then
    return vim.b[bufnr].git_branch
  end
  local branch = ""
  local fname = vim.api.nvim_buf_get_name(bufnr)
  local fdir = vim.fn.fnamemodify(fname, ":h")
  if fdir ~= "" and vim.fn.isdirectory(fdir) == 1 then
    local res = vim.system({ "git", "rev-parse", "--abbrev-ref", "HEAD" }, { cwd = fdir, text = true }):wait()
    if res.code == 0 then
      branch = (res.stdout or ""):gsub("%s+$", "")
    end
  end
  vim.b[bufnr].git_branch = branch
  return branch
end

function M.get()
  local mode = mode_map[vim.api.nvim_get_mode().mode] or "NORMAL"
  local errors = vim.diagnostic.count().error or 0
  local warns = vim.diagnostic.count().warning or 0

  local branch = get_branch()
  local branch_str = branch ~= "" and "  " .. branch or ""

  local diag_str = ""
  if errors > 0 then
    diag_str = diag_str .. " %#DiagnosticError#" .. errors .. "E%*"
  end
  if warns > 0 then
    diag_str = diag_str .. " %#DiagnosticWarn#" .. warns .. "W%*"
  end

  -- %t=文件名 %{&ft}=类型 %{&enc}=编码 %P=进度 %l:%c=行列 %* 复位高亮
  return table.concat({
    "%#ModeMsg#", mode, "%*",
    "%#StatusLine#", branch_str, diag_str, "%*",
    " %t ",
    "%=",
    "%#StatusLine# %{&ft} %{&enc} %P %l:%c %*",
  })
end

vim.o.statusline = "%!v:lua.require('statusline').get()"

return M
