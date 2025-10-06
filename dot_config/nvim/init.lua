-- init.lua

-- Install plugins with Neovim's built-in pack API
vim.schedule(function()
  local add = vim.pack.add
  -- Deps
  add({ 'https://github.com/nvim-lua/plenary.nvim' })
  -- Plugins
  add({ 'https://github.com/nvim-telescope/telescope.nvim', version = '0.1.8' }) -- requires plenary
  add({ 'https://github.com/Saghen/blink.cmp' })
  add({ 'https://github.com/neovim/nvim-lspconfig' })
  add({ 'https://github.com/nvim-treesitter/nvim-treesitter' })
end)

-- Treesitter (optional but recommended)
vim.defer_fn(function()
  local ok, ts = pcall(require, 'nvim-treesitter.configs')
  if ok then
    ts.setup({
      ensure_installed = { 'nix', 'lua', 'vim', 'bash', 'markdown', 'json', 'yaml' },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end
end, 0)

-- Telescope: setup + keymaps
vim.defer_fn(function()
  local ok, telescope = pcall(require, 'telescope')
  if ok then
    telescope.setup({})
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope: Find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep,  { desc = 'Telescope: Live grep' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers,    { desc = 'Telescope: Buffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags,  { desc = 'Telescope: Help tags' })
  end
end, 0)

-- blink.cmp: minimal defaults (Ctrl+y to accept)
vim.defer_fn(function()
  local ok, blink = pcall(require, 'blink.cmp')
  if ok then
    blink.setup({
      keymap = { preset = 'default' },
      -- add sources/snippets later if desired
    })
  end
end, 0)

-- LSP: 0.11+ API for nixd
local function on_attach(_, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end
  map('n', 'K',  vim.lsp.buf.hover,               'LSP: Hover')
  map('n', 'gd', vim.lsp.buf.definition,          'LSP: Goto definition')
  map('n', 'gr', vim.lsp.buf.references,          'LSP: References')
  map('n', 'gi', vim.lsp.buf.implementation,      'LSP: Implementation')
  map('n', '<leader>rn', vim.lsp.buf.rename,      'LSP: Rename')
  map('n', '<leader>ca', vim.lsp.buf.code_action, 'LSP: Code action')
  map('n', '<leader>fd', function() vim.diagnostic.open_float(nil, { scope = 'line' }) end, 'LSP: Line diagnostics')
  map('n', '[d', vim.diagnostic.goto_prev,        'LSP: Prev diagnostic')
  map('n', ']d', vim.diagnostic.goto_next,        'LSP: Next diagnostic')
end

-- Define nixd by name and enable
vim.lsp.config('nixd', {
  cmd = { 'nixd' },
  filetypes = { 'nix' },
  root_markers = { 'flake.nix', 'shell.nix', 'default.nix', '.git' },
  on_attach = on_attach,
  settings = {
    nixd = {
      -- Example:
      -- formatting = { command = { "alejandra" } },
      -- nixpkgs = { expr = "import (builtins.getFlake (toString ./.)).inputs.nixpkgs { }" },
    },
  },
})

vim.lsp.enable('nixd')
