local map = vim.keymap.set

map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><esc>", { desc = "Guardar" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar búsqueda" })

map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Buffer siguiente" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })
local function native_bdelete(args, force)
  local ok, err = pcall(vim.cmd, (force and "bdelete! " or "bdelete ") .. args)
  if not ok then
    vim.notify(err, vim.log.levels.ERROR)
  end
end

-- `:bdelete` cierra también la ventana, y el explorador pasa a ocupar todo el ancho.
-- Acá se cambia de buffer primero para que la ventana de código sobreviva.
local function close_buffer(force)
  local buf = vim.api.nvim_get_current_buf()
  if vim.bo[buf].buftype ~= "" or (vim.bo[buf].modified and not force) then
    native_bdelete("", force)
    return
  end
  vim.cmd("bprevious")
  if vim.api.nvim_get_current_buf() == buf then
    vim.cmd("enew")
  end
  native_bdelete(buf, force)
end

map("n", "<leader>bd", function() close_buffer(false) end, { desc = "Cerrar buffer" })

vim.api.nvim_create_user_command("Bd", function(cmd)
  if cmd.args ~= "" then
    native_bdelete(cmd.args, cmd.bang)
  else
    close_buffer(cmd.bang)
  end
end, { bang = true, nargs = "?", complete = "buffer", desc = "Cerrar buffer sin cerrar la ventana" })

map("ca", "bd", function()
  return (vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "bd") and "Bd" or "bd"
end, { expr = true })
