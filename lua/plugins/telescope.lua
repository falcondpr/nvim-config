return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
    { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers abiertos" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Archivos recientes" },
    { "<leader>gg", "<cmd>Telescope git_status<cr>", desc = "Source control (archivos modificados)" },
  },
  opts = {
    defaults = {
      file_ignore_patterns = { "node_modules/", "%.git/", "ios/Pods/", "android/build/" },
      mappings = {
        i = {
          ["<C-n>"] = "move_selection_next",
          ["<C-p>"] = "move_selection_previous",
        },
      },
    },
    pickers = {
      find_files = { hidden = true },
    },
  },
}
