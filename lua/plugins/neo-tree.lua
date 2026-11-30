return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  lazy = false,
  keys = {
    { "<leader>e", "<cmd>Neotree toggle filesystem<cr>", desc = "Explorador de archivos" },
    { "<leader>E", "<cmd>Neotree reveal filesystem<cr>", desc = "Mostrar archivo actual en el explorador" },
    { "<leader>gt", "<cmd>Neotree toggle git_status<cr>", desc = "Source control en árbol (commit/push)" },
  },
  opts = {
    event_handlers = {
      {
        -- git_status pide `--ignored=traditional`, que recorre node_modules entero (~2 s en repos grandes) y bloquea nvim
        event = "before_git_status",
        handler = function(ctx)
          if not vim.tbl_contains(ctx.status_args, "--untracked-files=all") then
            return
          end
          for i, arg in ipairs(ctx.status_args) do
            if arg:find("^%-%-ignored=") then
              ctx.status_args[i] = "--ignored=no"
            end
          end
        end,
      },
    },
    sources = { "filesystem", "git_status" },
    source_selector = {
      winbar = true,
      sources = {
        { source = "filesystem", display_name = " Archivos" },
        { source = "git_status", display_name = " Git" },
      },
    },
    window = {
      position = "right",
      width = 40,
      mappings = { ["<space>"] = "none" },
    },
    filesystem = {
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignored = true,
        never_show = { ".git", ".DS_Store" },
      },
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
    },
  },
}
