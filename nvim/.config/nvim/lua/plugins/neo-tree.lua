require("neo-tree").setup({
  enable_git_status = false,
  enable_diagnostics = false,
  popup_border_style = "rounded",
  window = {
    position = "float",
  },
  filesystem = {
    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      hide_gitignored = true
    }
  }
})

vim.keymap.set("n", "<leader>fe", "<cmd>Neotree toggle float<CR>", {
  desc = "Toggle file explorer",
  silent = true
})
