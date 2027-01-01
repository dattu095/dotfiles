require("which-key").setup({
  triggers = {
    { "<leader>", mode = { "n", "v" } }
  }
})

vim.keymap.set("n", "<leader>?", function()
  require("which-key").show({ global = false })
end, {
  desc = "Show buffer-local keymaps"
})
