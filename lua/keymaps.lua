local map = vim.keymap.set

map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><esc>", { desc = "Guardar" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar búsqueda" })

map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Buffer siguiente" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })
map("n", "<leader>bd", function()
  local buf = vim.api.nvim_get_current_buf()
  vim.cmd("bprevious")
  if vim.api.nvim_get_current_buf() == buf then
    vim.cmd("enew")
  end
  vim.cmd("bdelete " .. buf)
end, { desc = "Cerrar buffer" })
