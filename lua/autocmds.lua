-- [[ Basic Autocommands ]]

-- shada
vim.api.nvim_create_autocmd({ "CmdlineEnter", "CmdwinEnter" }, {
  once = true,
  callback = function()
    local shada = vim.fn.stdpath("state") .. "/shada/main.shada"
    vim.o.shadafile = shada
    vim.cmd("rshada! " .. shada)
  end,
})
local remove_shada_tmp_group = vim.api.nvim_create_augroup("RemoveShadaTmp", { clear = true })
vim.api.nvim_create_autocmd("VimLeavePre", {
  group = remove_shada_tmp_group,
  callback = function()
    local dir = vim.fn.stdpath("data") .. "/shada/"
    local shada_dir = vim.uv.fs_scandir(dir)
    if not shada_dir then
      return
    end

    local shada_temp = ""
    while shada_temp ~= nil do
      if string.find(shada_temp, ".tmp.") then
        local full_path = dir .. shada_temp
        os.remove(full_path)
      end
      shada_temp = vim.uv.fs_scandir_next(shada_dir)
    end
  end,
})
--  命令行窗口打开时自动进入插入模式
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function()
    vim.cmd("startinsert")
    vim.wo.number = false
    vim.wo.relativenumber = false
  end,
})
-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- 打开文件自动跳转到上次编辑位置，并展开折叠
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
  pattern = { "*" },
  callback = function()
    vim.api.nvim_exec2('silent! normal! g`"zv', { output = false })
  end,
})

-- Big file
vim.filetype.add({
  pattern = {
    [".*"] = {
      function(path, buf)
        if vim.bo[buf].filetype ~= "bigfile" and path and vim.fn.getfsize(path) > vim.g.bigfile_size then
          vim.bo[buf].syntax = ""
          vim.bo[buf].cursorline = false
          return "bigfile"
        else
          return nil
        end
      end,
    },
  },
})

vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  group = vim.api.nvim_create_augroup("auto_create_dir",{clear = true}),
  callback = function(event)
    local filename = event.match

    -- 忽略空路径
    if not filename or filename == "" then
      return
    end

    -- 跳过 URI（如 git://, https://, scp:// 等）
    if filename:find("://", 1, true) then
      return
    end

    -- 获取绝对父目录路径
    local dir = vim.fn.fnamemodify(filename, ":p:h")

    -- 创建目录（递归）
    vim.fn.mkdir(dir, "p")
  end,
})
