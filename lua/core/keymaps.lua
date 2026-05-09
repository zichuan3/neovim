local basic_keymaps = {
  -- 智能 j/k（支持 n/x/v）
  jump_down = { { "n", "x", "v" }, "j", 'v:count == 0 ? "gj" : "j"', { expr = true, desc = "Move cursor down" } },
  jump_up = { { "n", "x", "v" }, "k", 'v:count == 0 ? "gk" : "k"', { expr = true, desc = "Move cursor up" } },

  -- 窗口操作
	new_window_right = { "n", "<leader>wv", "<cmd>vsplit<cr>", {} },
	new_window_bottom = { "n", "<leader>ws", "<cmd>split<cr>", {} },
	window_jump_left = { "n", "<C-h>", "<C-w>h", {} },
	window_jump_right = { "n", "<C-l>", "<C-w>l", {} },
	window_jump_up = { "n", "<C-k>", "<C-w>k", {} },
	window_jump_down = { "n", "<C-j>", "<C-w>j", {} },
	resize_up = { "n", "<C-Up>", "<cmd>resize +2<cr>", {} },
	resize_down = { "n", "<C-Down>", "<cmd>resize -2<cr>", {} },
	resize_left = { "n", "<C-Left>", "<cmd>vertical resize -2<cr>", {} },
	resize_right = { "n", "<C-Right>", "<cmd>vertical resize +2<cr>", {} },

  -- 缓冲区导航
	buffer_next = { "n", "<S-l>", "<cmd>bnext<cr>", {} },
	buffer_prev = { "n", "<S-h>", "<cmd>bprevious<cr>", {} },

  -- 行移动（Alt+j/k）
  move_line_down_n = { "n", "<A-j>", ":execute 'move .+' . v:count1<cr>==", { desc = "Move line down" } },
  move_line_up_n = { "n", "<A-k>", ":execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move line up" } },
  move_line_down_i = { "i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move line down" } },
  move_line_up_i = { "i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move line up" } },
  move_line_down_v = { "v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", {} },
  move_line_up_v = { "v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", {} },  -- 左右移动行

  -- 缩进
  indent_left = { "v", "<", "<gv", {} },
	indent_right = { "v", ">", ">gv", {} },

  -- 黑洞寄存器，不复制粘贴
  black_hole_register = { { "n", "v" }, "\\", '"_' ,{}},

  -- insert 模式下，跳到行首行尾
  insert_home = { "i", "<C-a>", "<ESC>I", {} },
  insert_end = { "i", "<C-e>", "<ESC>A", {} },

  -- 命令行模式ctrl+a跳头部，ctrl+e跳尾部
  cmd_home = { "c", "<C-a>", "<Home>", {} },
  cmd_end = { "c", "<C-e>", "<End>", {} },

  -- 命令行模式退回普通模式
  normal_mode_in_terminal = { "t", "<Esc>", "<C-\\><C-n>" },

  -- 新行（Alt+o/O）
	new_line_below = { "n", "<A-o>", "o<Esc>", {} },
	new_line_above = { "n", "<A-O>", "O<Esc>", {} },

  -- 设置visual模式下p不作用
  disable_visual_past = { "v", "p", '"_dP', {} },
  disable_delete_register = { { "n", "v" }, "d", '"_d', {} },
  show_lsp_document = { { "n", "i" }, "<C-K>", vim.lsp.buf.signature_help, { desc = "Signature Help" } },

  -- coderunner
  run_by_filetype = { "n", "<leader>rr", ":RunCode<cr>", { noremap = true, silent = false } },
  run_the_project = { "n", "<leader>rp", ":RunProject<CR>", { noremap = true, silent = false } },

  -- undo = { { "n", "i", "v", "t", "c" }, "<C-z>", undo },
  visual_line = { "n", "V", "0v$" },
}

local function map_basic_keymaps(keymap_table)
	for name, spec in pairs(keymap_table) do
		-- Auto-generate description from key name (e.g., "jump_down" → "Jump Down")
		local desc = name:gsub("_", " "):gsub("^%l", string.upper)

		-- Normalize spec: expect { modes, lhs, rhs [, opts] }
		local modes = spec[1]
		local lhs = spec[2]
		local rhs = spec[3]
		local extra_opts = spec[4] or {}

		-- Merge default options
		local opts = vim.tbl_deep_extend("force", {
			desc = desc,
			silent = true,
			noremap = true,
			nowait = true,
		}, extra_opts)

		vim.keymap.set(modes, lhs, rhs, opts)
	end
end

map_basic_keymaps(basic_keymaps)

-- 下面的函数给外部文件调用的
local map = {}
function map:key(mode, lhs, rhs)
	vim.keymap.set(mode, lhs, rhs, { silent = true })
end

function map:cmd(key, cmd)
	vim.keymap.set("n", key, "<cmd>" .. cmd .. "<cr>", { silent = true })
end

function map:lua(key, txt_or_func)
	if type(txt_or_func) == "string" then
		vim.keymap.set("n", key, "<cmd>lua " .. txt_or_func .. "<cr>", { silent = true })
	else
		vim.keymap.set("n", key, txt_or_func, { silent = true })
	end
end

return map
