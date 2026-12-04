return {
  {
    "folke/tokyonight.nvim",
    lazy = true,
    priority = 1000
  },
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "nvim-tree/nvim-web-devicons" },
  { 
    'nvim-lualine/lualine.nvim', 
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require("lualine").setup()
    end
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function () 
      local configs = require("nvim-treesitter.configs")

      configs.setup({
          ensure_installed = { "c", "lua", "vim", "vimdoc", "python", "javascript", "html", "markdown", "markdown_inline", "rust" },
          sync_install = false,
          highlight = { enable = true },
          indent = { enable = true },  
        })
    end
  },
  { "ms-jpq/coq_nvim", branch = "coq" },
  { 
    "neovim/nvim-lspconfig",
    config = function()
      local coq = require("coq")
      -- require('lspconfig').pyright.setup(coq.lsp_ensure_capabilities({}))
      vim.lsp.config('pyright', coq.lsp_ensure_capabilities({}))
			vim.lsp.enable({'pyright'})
    end 
  },
  { 
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },
  { 
    "williamboman/mason-lspconfig.nvim", 
    opts = { ensure_installed = { "pyright" } },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)  
    end 
  },
  { 
    "Vigemus/iron.nvim", 
    config = function() 
      require("iron.core").setup({
        config ={
          scratch_repl = false,
          repl_open_cmd = require("iron.view").split.vertical.botright(80),
          highlight_last = "IronLastSent"
        }
      }) 
    end 
  },
  { 'echasnovski/mini.comment', version = '*',
		config = function()
			require('mini.comment').setup()
		end
	},
  {
    'nvim-telescope/telescope.nvim', tag = '0.1.5',
    dependencies = {'nvim-lua/plenary.nvim'},
    config = function()
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
      vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})   
    end
  },
	{ 'HiPhish/rainbow-delimiters.nvim',},
	{ 'jiangmiao/auto-pairs' },
  {
    "sourcegraph/sg.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
  },
	{ 
    "danymat/neogen", 
    config = function()
			require('neogen').setup({
				enabled = true,
				languages = {
					python = {
						template= {
							annotation_convention = "google_docstrings"
						}
					}
				}
			})
			local opts = { noremap = true, silent = true }
			vim.api.nvim_set_keymap("n", "<Leader>nf", ":lua require('neogen').generate()<CR>", opts)
		end,
    -- Uncomment next line if you want to follow only stable versions
    -- version = "*",
	},
	{
		"coder/claudecode.nvim",
		dependencies = { "folke/snacks.nvim" },
		config = true,
		-- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
		-- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
		-- spec defers loading until a <leader>a* mapping is pressed and the commands
		-- would not exist yet.
		cmd = {
			"ClaudeCode",
			"ClaudeCodeFocus",
			"ClaudeCodeSelectModel",
			"ClaudeCodeAdd",
			"ClaudeCodeSend",
			"ClaudeCodeTreeAdd",
			"ClaudeCodeStatus",
			"ClaudeCodeStart",
			"ClaudeCodeStop",
			"ClaudeCodeOpen",
			"ClaudeCodeClose",
			"ClaudeCodeDiffAccept",
			"ClaudeCodeDiffDeny",
			"ClaudeCodeCloseAllDiffs",
		},
		keys = {
			{ "<leader>a", nil, desc = "AI/Claude Code" },
			{ "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
			{ "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
			{ "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
			{ "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
			{ "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
			{ "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
			{ "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
			{
				"<leader>as",
				"<cmd>ClaudeCodeTreeAdd<cr>",
				desc = "Add file",
				ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
			},
			-- Diff management
			{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
			{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
		},
	},
	{
		"lavima/neonotebook.nvim",
		dependencies= {
			"lavima/image.nvim"
		},
		opts = {},
	},
	{
		"lavima/image.nvim",
		opts = {
			backend = "kitty",
			integrations = {
				-- Old .ipynb.out integration; neonotebook now draws images itself.
				neonotebook = { enabled = false },
			},
		},
	}
  -- {
  --   'lavima/image.nvim',
  --   config = function()
  --     -- default config
  --     require("image").setup({
  --       backend = "kitty",
  --       integrations = {
  --         markdown = {
  --           enabled = true,
  --           clear_in_insert_mode = false,
  --           download_remote_images = true,
  --           only_render_image_at_cursor = false,
  --           filetypes = { "markdown", "vimwiki" }, -- markdown extensions (ie. quarto) can go here
  --         },
  --         neorg = {
  --           enabled = true,
  --           clear_in_insert_mode = false,
  --           download_remote_images = true,
  --           only_render_image_at_cursor = false,
  --           filetypes = { "norg" },
  --         },
  --       },
  --       max_width = nil,
  --       max_height = nil,
  --       max_width_window_percentage = nil,
  --       max_height_window_percentage = 50,
  --       window_overlap_clear_enabled = false, -- toggles images when windows are overlapped
  --       window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
  --       editor_only_render_when_focused = false, -- auto show/hide images when the editor gains/looses focus
  --       tmux_show_only_in_active_window = false, -- auto show/hide images in the correct Tmux window (needs visual-activity off)
  --       hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp" }, -- render image files as images when opened
  --     })
  --   end
  -- },
  -- {
  --   'lavima/neonotebook.nvim',
  -- dependencies = { "lavima/image.nvim" },
  --   config = function()
  --     require('neonotebook').setup({})
  --   end
  -- },
}
