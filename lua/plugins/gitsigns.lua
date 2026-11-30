return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
      end

      map("]c", function() gs.nav_hunk("next") end, "Siguiente cambio")
      map("[c", function() gs.nav_hunk("prev") end, "Cambio anterior")
      map("<leader>gp", gs.preview_hunk, "Previsualizar cambio")
      map("<leader>gr", gs.reset_hunk, "Deshacer cambio")
      map("<leader>gd", gs.diffthis, "Diff contra el índice")
      map("<leader>gb", function() gs.blame_line({ full = true }) end, "Blame de la línea")
    end,
  },
}
