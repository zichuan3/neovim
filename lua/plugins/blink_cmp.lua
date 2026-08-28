return {
  {
    "saghen/blink.cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
      "saghen/blink.lib",
      "rafamadriz/friendly-snippets",
    },
    build = function()
      require("blink.cmp").build():pwait()
    end,
    config = function()
      require("blink.cmp").setup({
        snippets = {
          preset = "default",
        },
        appearance = {
          kind_icons = require("symbols"),
        },
        cmdline = {
          completion = {
            menu = {
              auto_show = function()
                return vim.fn.getcmdtype() == ":"
              end,
            },
            ghost_text = { enabled = true },
          },
          keymap = {
            preset = "none",
            ["<Tab>"] = { "accept" },
            ["<C-k>"] = { "select_prev", "fallback" },
            ["<C-j>"] = { "select_next", "fallback" },
          },
        },
        completion = {
          accept = {
            auto_brackets = { enabled = true },
          },
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
          },
          ghost_text = {
            enabled = true,
            show_without_selection = true,
          },
          list = {
            selection = {
              preselect = true,
              auto_insert = false,
            },
          },
          menu = {
            draw = {
              columns = {
                { "label", "label_description", gap = 1 },
                { "kind_icon" },
              },
              treesitter = { "lsp" },
            },
          },
          trigger = { show_on_keyword = true },
        },
        enabled = function()
          local filetype_is_allowed = not vim.tbl_contains({ "grug-far", "TelescopePrompt" }, vim.bo.filetype)
          local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(0))
          local filesize_is_allowed = true
          if ok and stats then
            filesize_is_allowed = stats.size < 100 * 1024
          end
          return filetype_is_allowed and filesize_is_allowed
        end,
        keymap = {
          preset = "none",
          ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
          ["<C-e>"] = { "hide", "fallback" },
          ["<Tab>"] = { "accept", "fallback" },
          ["<C-k>"] = { "select_prev", "fallback" },
          ["<C-j>"] = { "select_next", "fallback" },
          ["<C-d>"] = { "scroll_documentation_down", "fallback" },
          ["<C-u>"] = { "scroll_documentation_up", "fallback" },
        },
        sources = {
          default = function()
            local cmdwin_type = vim.fn.getcmdwintype()
            if cmdwin_type == "/" or cmdwin_type == "?" then
              return { "buffer" }
            elseif cmdwin_type == ":" or cmdwin_type == "@" then
              return { "cmdline" }
            end
            return { "lsp", "path", "snippets", "buffer" }
          end,
          providers = {
            path = {
              score_offset = 95,
              opts = {
                get_cwd = function()
                  return vim.fn.getcwd()
                end,
              },
            },
            buffer = {
              score_offset = 20,
            },
          },
        },
      })
    end,
  },
}
