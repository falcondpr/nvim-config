vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.path:append("**")
opt.wildmenu = true
opt.wildignore:append({
  "*/node_modules/*",
  "*/ios/Pods/*",
  "*/.git/*",
  "*/android/build/*",
})

opt.number = true
opt.relativenumber = true
opt.scrolloff = 8
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true

opt.signcolumn = "yes"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.undofile = true
opt.updatetime = 250

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<C-n>"] = "move_selection_next",
              ["<C-p>"] = "move_selection_previous",
            },
          },
        },
      })

      local builtin = require("telescope.builtin")
      local map = vim.keymap.set
      map("n", "<leader>ff", builtin.find_files,  { desc = "Buscar archivos" })
      map("n", "<leader>fg", builtin.live_grep,   { desc = "Buscar texto (grep)" })
      map("n", "<leader>fb", builtin.buffers,     { desc = "Buffers abiertos" })
      map("n", "<leader>fr", builtin.oldfiles,    { desc = "Archivos recientes" })
      map("n", "<leader>fh", builtin.help_tags,   { desc = "Ayuda de nvim" })
      map("n", "<leader>gs", builtin.git_status,  { desc = "Archivos modificados (git status)" })
      map("n", "<leader>gc", builtin.git_commits, { desc = "Commits (git log)" })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        on_attach = function(bufnr)
          local gs = require("gitsigns")
          local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end

          map("n", "]c", function()
            if vim.wo.diff then return "]c" end
            vim.schedule(function() gs.nav_hunk("next") end)
            return "<Ignore>"
          end, "Siguiente cambio (hunk)")

          map("n", "[c", function()
            if vim.wo.diff then return "[c" end
            vim.schedule(function() gs.nav_hunk("prev") end)
            return "<Ignore>"
          end, "Anterior cambio (hunk)")

          map("n", "<leader>gp", gs.preview_hunk,         "Previsualizar cambio")
          map("n", "<leader>gr", gs.reset_hunk,           "Deshacer bloque de cambios")
          map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "git blame de la línea")
        end,
      })
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "typescript", "tsx", "javascript", "json",
        "lua", "markdown", "bash", "css",
      }

      require("nvim-treesitter").install(parsers)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "typescript", "typescriptreact", "javascript", "javascriptreact",
          "json", "lua", "markdown", "sh", "bash", "css",
        },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        window = {
          position = "right",
          width = 42,
        },
        filesystem = {
          filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = true,
          },
          follow_current_file = {
            enabled = true,
          },
          use_libuv_file_watcher = true,
        },
      })

      vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Árbol de archivos" })
    end,
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup({})

      local ok, cmp = pcall(require, "cmp")
      if ok then
        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
      end
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
          globalstatus = true,
        },
      })
    end,
  },

  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          javascript     = { "biome-check" },
          javascriptreact = { "biome-check" },
          typescript     = { "biome-check" },
          typescriptreact = { "biome-check" },
          json           = { "biome-check" },
          jsonc          = { "biome-check" },
          css            = { "biome-check" },
        },
        format_on_save = {
          timeout_ms = 3000,
          lsp_format = "never",
        },
      })

      vim.keymap.set({ "n", "v" }, "<leader>cf", function()
        require("conform").format({ async = false })
      end, { desc = "Formatear con Biome" })
    end,
  },

  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          diagnostics = "nvim_lsp",
          offsets = {
            {
              filetype = "neo-tree",
              text = "Explorer",
              separator = true,
            },
          },
        },
      })

      local map = vim.keymap.set
      map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Buffer siguiente" })
      map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Buffer anterior" })
      map("n", "<leader>bd", function()
        local buf = vim.api.nvim_get_current_buf()
        vim.cmd("bprevious")
        if vim.api.nvim_get_current_buf() == buf then
          vim.cmd("enew")
        end
        vim.cmd("bdelete " .. buf)
      end, { desc = "Cerrar buffer" })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("mason").setup()

      require("mason-lspconfig").setup({
        ensure_installed = { "ts_ls" },
      })

      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("ts_ls", {
        capabilities = capabilities,
      })
      vim.lsp.enable("ts_ls")

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client then
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end

          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
          end

          map("gd", vim.lsp.buf.definition, "Ir a definición")
          map("gD", vim.lsp.buf.declaration, "Ir a declaración")
          map("K", vim.lsp.buf.hover, "Hover (tipos)")
          map("gi", vim.lsp.buf.implementation, "Implementación")
          map("gr", vim.lsp.buf.references, "Referencias")
          map("<leader>rn", vim.lsp.buf.rename, "Renombrar")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Diagnóstico anterior")
          map("]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Diagnóstico siguiente")
          map("<leader>ld", vim.diagnostic.open_float, "Ver diagnóstico")
        end,
      })
    end,
  },

  {
    "akinsho/toggleterm.nvim",
    event = "VeryLazy",
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<c-\>]],
        direction = "horizontal",
        size = 15,
      })

      vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "Terminal flotante" })
      vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", { desc = "Terminal horizontal" })
    end,
  },

}, {
  install = { colorscheme = { "habamax" } },
  checker = { enabled = false },
})

local function make_transparent()
  local groups = {
    "Normal", "NormalNC", "NormalFloat", "FloatBorder",
    "SignColumn", "LineNr", "EndOfBuffer",
    "TelescopeNormal", "TelescopeBorder",
    "TelescopePromptNormal", "TelescopePromptBorder",
    "TelescopeResultsNormal", "TelescopePreviewNormal",
    "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer",
  }
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = "none" })
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = make_transparent,
})

make_transparent()
