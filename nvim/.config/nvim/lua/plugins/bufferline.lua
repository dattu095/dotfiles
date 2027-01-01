require("bufferline").setup({
  highlights = require("catppuccin.special.bufferline").get_theme(),
  options = {
    always_show_bufferline = false,

    custom_filter = function(buf_number)
      local ft = vim.bo[buf_number].filetype

      return ft ~= "alpha" and ft ~= "neo-tree"
    end,

    offsets = {
      {
        filetype = "neo-tree",
        text = "File Explorer",
        highlight = "Directory",
        separator = true,
      },
    },
  },
})
