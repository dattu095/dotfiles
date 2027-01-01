-- vim.pack is available in Neovim 0.12+
-- So check for Neovim version
if vim.fn.has("nvim-0.12") ~= 1 then
  error("This configuration requires Neovim 0.12+ (vim.pack). Please upgrade Neovim.")
end

-- Set leaders before loading any modules that define keymaps
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config")
require("plugins")
