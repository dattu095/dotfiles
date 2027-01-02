local ts_group = vim.api.nvim_create_augroup("TSGroup", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = ts_group,
  callback = function(args)
    local buf = args.buf
    local filetype = args.match
    local lang = vim.treesitter.language.get_lang(filetype)

    if not lang then
      return
    end

    local ts = require("nvim-treesitter")
    local available = ts.get_available()
    
    if not vim.tbl_contains(available, lang) then
      return 
    end

    local installed = pcall(vim.treesitter.language.inspect, lang)

    if not installed then
      vim.notify(
        "Installing Treesitter parser: " .. lang,
        vim.log.levels.INFO
      )
      ts.install(lang):wait()
      vim.notify(
        "Treesitter parser installed: " .. lang,
        vim.log.levels.INFO
      )
    end

    vim.treesitter.start(buf)

    vim.notify(
      "Treesitter running: " .. lang,
      vim.log.levels.INFO
    )
  end
})
