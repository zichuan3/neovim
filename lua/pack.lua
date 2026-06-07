local M = {}

local loaded = {}

local specs = {
  { src = "https://github.com/folke/tokyonight.nvim.git", name = "tokyonight.nvim", version = "cdc07ac78467a233fd62c493de29a17e0cf2b2b6" },
  { src = "https://github.com/echasnovski/mini.icons.git", name = "mini.icons", version = "bac6317300e205335df425296570d84322730067" },
  { src = "https://github.com/folke/snacks.nvim.git", name = "snacks.nvim", version = "ad9ede6a9cddf16cedbd31b8932d6dcdee9b716e" },
  { src = "https://github.com/folke/which-key.nvim.git", name = "which-key.nvim", version = "3aab2147e74890957785941f0c1ad87d0a44c15a" },
  { src = "https://github.com/folke/trouble.nvim.git", name = "trouble.nvim", version = "bd67efe408d4816e25e8491cc5ad4088e708a69a" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git", name = "nvim-treesitter", version = "4916d6592ede8c07973490d9322f187e07dfefac" },
  { src = "https://github.com/hiphish/rainbow-delimiters.nvim.git", name = "rainbow-delimiters.nvim", version = "08783ec022e7ddefe0f12a16f1ac4968f55478b0" },
  { src = "https://github.com/MunifTanjim/nui.nvim.git", name = "nui.nvim", version = "de740991c12411b663994b2860f1a4fd0937c130" },
  { src = "https://github.com/folke/noice.nvim.git", name = "noice.nvim", version = "7bfd942445fb63089b59f97ca487d605e715f155" },
  { src = "https://github.com/brenton-leighton/multiple-cursors.nvim.git", name = "multiple-cursors.nvim", version = "1ac15d047a4b265cc2389957bcc56ee561b29e02" },
  { src = "https://github.com/echasnovski/mini.tabline.git", name = "mini.tabline", version = "169af955ad2ed0ffcc3d2c83e850bcc7eaac2f0e" },
  { src = "https://github.com/echasnovski/mini.files.git", name = "mini.files", version = "3e247eb12ca8c05622ceb8745f9004f761b22ef8" },
  { src = "https://github.com/echasnovski/mini.diff.git", name = "mini.diff", version = "ab11575a6c147ecfba894d676d0c93e855021d34" },
  { src = "https://github.com/echasnovski/mini.nvim.git", name = "mini.nvim", version = "be81509b7160aa02264a59789164a2e1c4a6750a" },
  { src = "https://github.com/williamboman/mason.nvim.git", name = "mason.nvim", version = "cb8445f8ce85d957416c106b780efd51c6298f89" },
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim.git", name = "render-markdown.nvim", version = "3f3eea97b80839f629c951ca660ffd125bfa5b34" },
  { src = "https://github.com/nvim-lualine/lualine.nvim.git", name = "lualine.nvim", version = "131a558e13f9f28b15cd235557150ccb23f89286" },
  { src = "https://github.com/folke/lazydev.nvim.git", name = "lazydev.nvim", version = "ff2cbcba459b637ec3fd165a2be59b7bbaeedf0d" },
  { src = "https://github.com/b0o/incline.nvim.git", name = "incline.nvim", version = "8b54c59bcb23366645ae10edca6edfb9d3a0853e" },
  { src = "https://github.com/MagicDuck/grug-far.nvim.git", name = "grug-far.nvim", version = "21790e59dd0109a92a70cb874dd002af186314f5" },
  { src = "https://github.com/stevearc/conform.nvim.git", name = "conform.nvim", version = "dca1a190aa85f9065979ef35802fb77131911106" },
  { src = "https://github.com/rafamadriz/friendly-snippets.git", name = "friendly-snippets", version = "6cd7280adead7f586db6fccbd15d2cac7e2188b9" },
  { src = "https://github.com/saghen/blink.cmp.git", name = "blink.cmp", version = "78336bc89ee5365633bcf754d93df01678b5c08f" },
  { src = "https://github.com/CRAG666/code_runner.nvim.git", name = "code_runner.nvim", version = "eed10eb4953bc172d7652f30d289a4e575028a98" },
  { src = "https://github.com/windwp/nvim-autopairs.git", name = "nvim-autopairs", version = "59bce2eef357189c3305e25bc6dd2d138c1683f5" },
  { src = "https://github.com/akinsho/toggleterm.nvim.git", name = "toggleterm.nvim", version = "50ea089fc548917cc3cc16b46a8211833b9e3c7c" },
  { src = "https://github.com/kylechui/nvim-surround.git", name = "nvim-surround", version = "61319d4bd1c5e336e197defa15bd104c51f0fb29" },
}

local dependencies = {
  ["noice.nvim"] = { "nui.nvim" },
  ["nvim-treesitter"] = { "rainbow-delimiters.nvim" },
  ["mini.tabline"] = { "mini.icons" },
  ["mini.files"] = { "mini.icons" },
  ["render-markdown.nvim"] = { "nvim-treesitter", "mini.nvim" },
  ["lualine.nvim"] = { "mini.icons" },
  ["conform.nvim"] = { "mason.nvim" },
  ["blink.cmp"] = { "friendly-snippets", "lazydev.nvim" },
}

local setups = {
  ["tokyonight.nvim"] = function()
    require("tokyonight").setup({
      style = "storm",
      styles = {
        comments = { italic = true },
        keywords = { italic = false },
      },
    })
  end,
  ["mini.icons"] = function()
    require("mini.icons").setup()
  end,
  ["which-key.nvim"] = function()
    require("plugins.whichkey").setup()
  end,
  ["trouble.nvim"] = function()
    require("plugins.trouble").setup()
  end,
  ["nvim-treesitter"] = function()
    require("plugins.treesitter").setup()
  end,
  ["snacks.nvim"] = function()
    require("plugins.snacks").setup()
  end,
  ["noice.nvim"] = function()
    require("plugins.noice").setup()
  end,
  ["multiple-cursors.nvim"] = function()
    require("plugins.multiple_cursor").setup()
  end,
  ["mini.tabline"] = function()
    require("plugins.mini_tabline").setup()
  end,
  ["mini.files"] = function()
    require("plugins.mini_files").setup()
  end,
  ["mini.diff"] = function()
    require("plugins.mini_diff").setup()
  end,
  ["mason.nvim"] = function()
    require("plugins.mason").setup()
  end,
  ["render-markdown.nvim"] = function()
    require("plugins.markdown").setup()
  end,
  ["lualine.nvim"] = function()
    require("plugins.lualine").setup()
  end,
  ["lazydev.nvim"] = function()
    require("plugins.lazydev").setup()
  end,
  ["incline.nvim"] = function()
    require("plugins.incline").setup()
  end,
  ["grug-far.nvim"] = function()
    require("plugins.grug_far").setup()
  end,
  ["conform.nvim"] = function()
    require("plugins.conform").setup()
  end,
  ["blink.cmp"] = function()
    require("plugins.blink_cmp").setup()
  end,
  ["code_runner.nvim"] = function()
    require("code_runner").setup({
      filetype = {
        python = "uv run $fileName",
        java = {
          "cd $dir &&",
          "javac $fileName &&",
          "java $fileNameWithoutExt",
        },
        cs = "dotnet run",
      },
    })
  end,
  ["nvim-autopairs"] = function()
    require("nvim-autopairs").setup({
      ignored_next_char = "[%w%.]",
    })
  end,
  ["toggleterm.nvim"] = function()
    require("toggleterm").setup({
      open_mapping = [[<C-\>]],
      direction = "float",
      hide_numbers = true,
      start_in_insert = true,
      float_opts = {
        width = 100,
        height = 25,
      },
    })
  end,
  ["nvim-surround"] = function()
    require("nvim-surround").setup()
  end,
}

local function load_plugin(name)
  if loaded[name] then
    return
  end

  for _, dep in ipairs(dependencies[name] or {}) do
    load_plugin(dep)
  end

  vim.cmd.packadd({ name, bang = false, magic = { file = false } })
  loaded[name] = true

  local setup = setups[name]
  if setup then
    setup()
  end
end

local function on_event(events, plugin)
  vim.api.nvim_create_autocmd(events, {
    group = vim.api.nvim_create_augroup("pack-" .. plugin .. "-event", { clear = true }),
    once = true,
    callback = function()
      load_plugin(plugin)
    end,
  })
end

local function on_filetype(filetypes, plugin)
  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("pack-" .. plugin .. "-ft", { clear = true }),
    pattern = filetypes,
    once = true,
    callback = function()
      load_plugin(plugin)
    end,
  })
end

local function proxy_command(plugin, command, opts)
  vim.api.nvim_create_user_command(command, function(args)
    pcall(vim.api.nvim_del_user_command, command)
    load_plugin(plugin)
    local line = command .. (args.bang and "!" or "")
    if args.args ~= "" then
      line = line .. " " .. args.args
    end
    vim.cmd(line)
  end, opts or { nargs = "*", bang = true })
end

local function proxy_keymap(mode, lhs, plugin, rhs, opts)
  vim.keymap.set(mode, lhs, function()
    load_plugin(plugin)
    if type(rhs) == "function" then
      return rhs()
    end
    local keys = vim.api.nvim_replace_termcodes(rhs, true, false, true)
    vim.api.nvim_feedkeys(keys, "m", false)
  end, opts or {})
end

local function setup_build_hooks()
  vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("pack-build-hooks", { clear = true }),
    callback = function(ev)
      if ev.data and ev.data.spec and ev.data.spec.name == "nvim-treesitter" then
        if ev.data.kind == "install" or ev.data.kind == "update" then
          pcall(vim.cmd, "TSUpdate")
        end
      end
    end,
  })
end

local function setup_start_plugins()
  load_plugin("tokyonight.nvim")
  load_plugin("mini.icons")
  load_plugin("snacks.nvim")
end

local function setup_deferred_plugins()
  on_event("VimEnter", "which-key.nvim")
  on_event("VimEnter", "mini.tabline")
  on_event("VimEnter", "mini.diff")
  on_event("VimEnter", "lualine.nvim")
  on_event("VimEnter", "noice.nvim")
  on_event("VimEnter", "nvim-surround")
  on_event("VimEnter", "multiple-cursors.nvim")
  on_event({ "BufReadPost", "BufNewFile" }, "nvim-treesitter")
  on_event("BufReadPre", "incline.nvim")
  on_event("InsertEnter", "nvim-autopairs")
  on_event({ "InsertEnter", "CmdlineEnter" }, "blink.cmp")
  on_filetype({ "lua" }, "lazydev.nvim")
end

local function setup_plugin_commands()
  proxy_command("trouble.nvim", "Trouble", { nargs = "*", bang = true })
  proxy_command("mason.nvim", "Mason", { nargs = "*" })
  proxy_command("render-markdown.nvim", "RenderMarkdown", { nargs = "*", bang = true })
  proxy_command("grug-far.nvim", "GrugFar", { nargs = "*", bang = true })
  proxy_command("conform.nvim", "ConformInfo", { nargs = "*" })
  proxy_command("toggleterm.nvim", "ToggleTerm", { nargs = "*", bang = true })
  proxy_command("toggleterm.nvim", "TermExec", { nargs = "*", bang = true })
  proxy_command("code_runner.nvim", "RunCode", { nargs = "*" })
  proxy_command("code_runner.nvim", "RunFile", { nargs = "*" })
  proxy_command("code_runner.nvim", "RunProject", { nargs = "*" })
  proxy_command("code_runner.nvim", "RunClose", { nargs = "*" })
end

local function setup_plugin_keymaps()
  proxy_keymap("n", "<leader>lt", "trouble.nvim", function()
    require("trouble").toggle("diagnostics focus=true")
  end, { desc = "trouble toggle", silent = true })

  proxy_keymap("n", "<leader>e", "mini.files", function()
    require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
  end, { desc = "Open explorer" })

  proxy_keymap("n", "<leader>go", "mini.diff", function()
    require("mini.diff").toggle_overlay(0)
  end, { desc = "Toggle mini.diff overlay" })

  proxy_keymap({ "n", "x" }, "<leader>lf", "conform.nvim", function()
    require("conform").format({ async = true })
  end, { desc = "Format buffer" })

  proxy_keymap({ "n", "v" }, "<leader>rg", "grug-far.nvim", function()
    local grug = require("grug-far")
    local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
    grug.open({
      transient = true,
      prefills = {
        filesFilter = ext and ext ~= "" and "*." .. ext or nil,
      },
    })
  end, { desc = "Search and Replace" })

  proxy_keymap("c", "<S-Enter>", "noice.nvim", function()
    require("noice").redirect(vim.fn.getcmdline())
  end, { desc = "Redirect Cmdline" })
  proxy_keymap("n", "<leader>nl", "noice.nvim", function()
    require("noice").cmd("last")
  end, { desc = "Noice Last Message" })
  proxy_keymap("n", "<leader>nd", "noice.nvim", function()
    require("noice").cmd("dismiss")
  end, { desc = "clear all notice" })

  proxy_keymap("n", [[<C-\>]], "toggleterm.nvim", [[<Cmd>ToggleTerm<CR>]], { desc = "Toggle Terminal" })
  proxy_keymap("n", "<leader>rr", "code_runner.nvim", [[<Cmd>RunCode<CR>]], { desc = "Run Code", silent = false })
  proxy_keymap("n", "<leader>rp", "code_runner.nvim", [[<Cmd>RunProject<CR>]], { desc = "Run Project", silent = false })
end

function M.setup()
  setup_build_hooks()
  vim.pack.add(specs, { confirm = false, load = false })
  setup_start_plugins()
  setup_deferred_plugins()
  setup_plugin_commands()
  setup_plugin_keymaps()
end

function M.load(name)
  load_plugin(name)
end

return M
