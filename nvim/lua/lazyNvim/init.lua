local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
local uv = vim.uv or vim.loop

-- Auto-install lazy.nvim if not present
if not uv.fs_stat(lazypath) then
  print('Installing lazy.nvim....')
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable', -- latest stable release
    lazypath,
  })
  print('Done.')
end

vim.opt.rtp:prepend(lazypath)


--Put Plugins you wish to install here
require('lazy').setup({
	--Ghostty Theme Sync
	{
		'landerson02/ghostty-theme-sync.nvim',
		--- @type GhosttySyncConfig
		opts = {
			ghostty_config_path = vim.fn.expand("~/.config/ghostty/config"),
			persist_nvim_theme = true,
			nvim_config_path = vim.fn.expand("~/.config/nvim/lua/settings/init.lua"),
		},
	},
  --colorschemes
  {'folke/tokyonight.nvim'},
	{
  "binhtran432k/dracula.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
	},
--	{
  --  "baliestri/aura-theme",
    --lazy = false,
    --priority = 1000,
    --config = function(plugin)
      --vim.opt.rtp:append(plugin.dir .. "/packages/neovim")
      --vim.cmd([[colorscheme aura-dark]])
    --end
  --},
  --mason language server support
  {'williamboman/mason.nvim'},
  {'williamboman/mason-lspconfig.nvim'},
	{
		'pmizio/typescript-tools.nvim',
		dependencies = {'nvim-lua/plenary.nvim', 'neovim/nvim-lspconfig'},
		enabled = false, -- Disabled because it caused problems with Deno and Fresh. Enable this for a NextJs project. 
		opts = {},
	},
  --nvim-treesitter
  {"nvim-treesitter/nvim-treesitter", 
    build = ":TSUpdate",
  },
  --telescope
  {
    'nvim-telescope/telescope.nvim', branch = '0.1.x',
      dependencies = { 'nvim-lua/plenary.nvim' }
  },
	--autopairs
	{'jiangmiao/auto-pairs'},
	--configures vertical code indentation lines
	{ "lukas-reineke/indent-blankline.nvim" },
  -- LSP Support
  {
    'VonHeikemen/lsp-zero.nvim',
    branch = 'v4.x',
    lazy = true,
    config = false,
  },
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      {'hrsh7th/cmp-nvim-lsp'},
    }
  },
  -- Autocompletion
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      {
        'L3MON4D3/LuaSnip',
        build = 'make install_jsregexp',
      }
    },
  },
})
