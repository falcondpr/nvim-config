# Neovim para gente de VSCode

Base mínima de **Neovim 0.12+**: explorador a la derecha, buscador de archivos y de texto, y source control. Nada más. Todo lo demás se agrega de a una cosa por vez.

- **Tecla líder:** barra espaciadora (`<leader>` = `espacio`)
- **Plugins:** lazy.nvim (se autoinstala), telescope, neo-tree, gitsigns, treesitter, catppuccin

## Requisitos

```bash
brew install neovim ripgrep fd
npm install -g tree-sitter-cli
brew install --cask font-jetbrains-mono-nerd-font   # y elegirla en la terminal
```

## Instalación

```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
git clone https://github.com/falcondpr/nvim-config ~/.config/nvim
nvim
```

La primera vez se instalan los plugins y se compilan los parsers de treesitter. Esperá a que termine y reiniciá.

Para probarla sin tocar tu config actual: cloná en `~/.config/nvim-simple` y abrí con `NVIM_APPNAME=nvim-simple nvim`.

## Atajos

### Buscar

| Atajo | Acción |
|---|---|
| `<leader>ff` o `Ctrl-p` | Buscar archivos por nombre |
| `<leader>fg` | Buscar texto en todo el proyecto |
| `<leader>fb` | Buffers abiertos |
| `<leader>fr` | Archivos recientes |

Dentro del buscador: `Ctrl-n` / `Ctrl-p` para moverte, `Enter` abre, `Esc` cierra.

### Explorador (a la derecha)

| Atajo | Acción |
|---|---|
| `<leader>e` | Abrir / cerrar el explorador |
| `<leader>E` | Mostrar el archivo actual en el árbol |
| `a` / `d` / `r` | Crear / borrar / renombrar |
| `c` / `x` / `p` | Copiar / cortar / pegar |
| `H` | Mostrar / ocultar archivos ocultos |
| `Enter` | Abrir archivo / expandir carpeta (`espacio` queda libre para la tecla líder) |
| `Ctrl-w h` | Volver al código |
| `q` | Cerrar |

Arriba del panel hay dos pestañas clickeables: **Archivos** y **Git**.

### Source control

| Atajo | Acción |
|---|---|
| `<leader>gg` | Lista plana de archivos modificados, con preview del diff |
| `<leader>gt` | Panel de source control en árbol (a la derecha) |

En la lista de `<leader>gg`: escribí para filtrar, `Enter` abre el archivo, `Tab` hace stage / unstage.

En el panel de `<leader>gt`: `ga` stage del archivo · `gu` unstage · `A` stage de todo · `gr` descartar cambios · `gc` commit · `gp` push · `gg` commit + push.

En el código (gitsigns):

| Atajo | Acción |
|---|---|
| `]c` / `[c` | Siguiente / anterior cambio |
| `<leader>gp` | Previsualizar el cambio |
| `<leader>gr` | Deshacer el cambio |
| `<leader>gd` | Diff del archivo contra el índice |
| `<leader>gb` | Blame de la línea |

### General

| Atajo | Acción |
|---|---|
| `Ctrl-s` | Guardar |
| `Esc` | Limpiar el resaltado de búsqueda |
| `Shift-l` / `Shift-h` | Buffer siguiente / anterior |
| `<leader>bd` | Cerrar buffer sin romper el layout |

## Estructura

```
init.lua              leader + carga de módulos
lua/options.lua       opciones del editor
lua/keymaps.lua       atajos generales
lua/lazy-setup.lua    bootstrap de lazy.nvim
lua/plugins/*.lua     un archivo por plugin (lazy los importa solos)
```

Para sumar algo nuevo: un archivo nuevo en `lua/plugins/` que devuelva la spec del plugin.

## Rendimiento

El panel de árbol de source control (`<leader>gt`) corre `git status` sin `--ignored` (hook `before_git_status` en `lua/plugins/neo-tree.lua`). Con el default de neo-tree, en un monorepo con `node_modules` grande tardaba ~2 s en abrir.

## Lo que no está (a propósito)

Se agrega cuando haga falta, de a uno:

1. LSP (`vim.lsp.config` + `vim.lsp.enable`, con servidores instalados por brew/npm)
2. Autocompletado (Neovim 0.12 trae `vim.lsp.completion` nativo)
3. Formateo al guardar (conform + Biome)
4. Statusline, tabs de buffers, terminal integrada
