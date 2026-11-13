-- Disable unused language providers
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0

-- Spell check
vim.opt.spelllang = { "en_gb", "pl" }
vim.opt.spellsuggest = "best,9"
vim.opt.spell = true

-- Copilot
vim.g.copilot_filetypes = {
  gitcommit = true,
  markdown = true,
}

-- Plugins
vim.pack.add({
  "https://github.com/LnL7/vim-nix",
  "https://github.com/github/copilot.vim",
  "https://github.com/CopilotC-Nvim/CopilotChat.nvim",
  "https://github.com/nvim-lua/plenary.nvim", -- required by CopilotChat
}, { confirm = false })