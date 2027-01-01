require("catppuccin").setup({
  flavour = "mocha",
  integrations = {
    alpha = true,
    neo_tree = true,
    which_key = true,
    lualine = false,
    bufferline = true,
    noice = true,
    notify = true
  }
})

vim.cmd.colorscheme("catppuccin-mocha")
