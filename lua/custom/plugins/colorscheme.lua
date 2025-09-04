return {
  {
    'rrethy/base16-nvim',
    lazy = false,
    priority = 1000,
  },
  {
    'zenbones-theme/zenbones.nvim',
    -- optionally install lush. allows for more configuration or extending the colorscheme
    -- if you don't want to install lush, make sure to set g:zenbones_compat = 1
    -- in vim, compat mode is turned on as lush only works in neovim.
    dependencies = 'rktjmp/lush.nvim',
    lazy = false,
    priority = 1000,
    -- you can set set configuration options here
    config = function()
      -- Disable italics globally
      vim.g.zenbones_italic_comments = false
      vim.g.zenbones_italic_keywords = false
      vim.g.zenbones_italic_functions = false
      vim.g.zenbones_italic_variables = false

      vim.g.zenbones_darken_comments = 45
      --      vim.cmd.colorscheme 'kanagawabones'
      -- Force remove italics from all highlight groups
      vim.cmd [[
  highlight Comment cterm=NONE gui=NONE
  highlight String cterm=NONE gui=NONE  
]]
    end,
  },
  {
    'webhooked/kanso.nvim',
    lazy = false,
    priority = 1000,
  },
  --{ 'ellisonleao/gruvbox.nvim', priority = 1000, config = true, opts = ... }
  ---- lackluster .
  ---- example lazy.nvim install setup
  --return {
  --"slugbyte/lackluster.nvim",
  --lazy = false,
  --priority = 1000,
  --init = function()
  --vim.cmd.colorscheme("lackluster")
  ---- vim.cmd.colorscheme("lackluster-hack") -- my favorite
  ---- vim.cmd.colorscheme("lackluster-mint")
  --end,
  --},
}
