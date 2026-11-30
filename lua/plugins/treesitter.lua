local filetypes = {
  "typescript", "typescriptreact", "javascript", "javascriptreact",
  "json", "lua", "markdown", "sh", "bash", "css",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "typescript", "tsx", "javascript", "json",
      "lua", "markdown", "bash", "css",
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
