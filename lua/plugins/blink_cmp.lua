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
      -- Hard rule: blink.cmp must be on v1.x. v2.x has breaking API changes and
      -- this config is written for 1.10.x. Check the installed tag via git so a
      -- silent upgrade (e.g. user removes the `version` pin) is caught loudly.
      -- LazyVim.cmp.expand equivalent: vim.snippet.expand with top-level session
      -- fix (avoids nested-session issues when picking a new completion inside a
      -- snippet placeholder). LazyVim: see lua/lazyvim/util/cmp.lua M.expand.
      local function expand_snippet(snippet)
        local session = vim.snippet.active() and vim.snippet._session or nil
        local ok, err = pcall(vim.snippet.expand, snippet)
        if not ok then
          vim.notify(
            ("Failed to parse snippet.\n%s"):format(err),
            vim.log.levels.WARN,
            { title = "vim.snippet" }
          )
        end
        if session then
          vim.snippet._session = session
        end
      end

      -- LazyVim.cmp.map equivalent: dispatches named actions, returns true when
      -- handled so blink stops the chain. LazyVim: see M.map / M.actions.
      local actions = {
        snippet_forward = function()
          if vim.snippet and vim.snippet.active({ direction = 1 }) then
            vim.schedule(function()
              vim.snippet.jump(1)
            end)
            return true
          end
        end,
        snippet_backward = function()
          if vim.snippet and vim.snippet.active({ direction = -1 }) then
            vim.schedule(function()
              vim.snippet.jump(-1)
            end)
            return true
          end
        end,
      }

      local function map(action_names)
        return function()
          for _, name in ipairs(action_names) do
            local ret = actions[name] and actions[name]()
            if ret then
              return true
            end
          end
          return false
        end
      end

      require("blink.cmp").setup({
        snippets = {
          preset = "default",
          expand = expand_snippet,
        },
        appearance = {
          use_nvim_cmp_as_default = false,
          nerd_font_variant = "mono",
          kind_icons = require("symbols"),
        },
        cmdline = {
          enabled = true,
          completion = {
            -- 预选第一项，Tab 才能直接接受（preselect = false 时菜单开着但没有选中项，accept 不生效）
            list = { selection = { preselect = true } },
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
          ["<Tab>"] = { map({ "snippet_forward" }), "accept", "fallback" },
          ["<S-Tab>"] = { map({ "snippet_backward" }), "fallback" },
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
