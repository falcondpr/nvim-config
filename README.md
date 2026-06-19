# Configuración de Neovim

<p align="center">
  <img src="./images/capture-1.png" alt="Captura de la configuración de Neovim" width="100%">
</p>

Configuración personal de **Neovim** pensada para trabajar en proyectos
**React Native / TypeScript**, con autocompletado, LSP, formateo automático con
**Biome**, explorador de archivos, búsqueda fuzzy y un terminal integrado.

- **Editor:** Neovim `0.12.x`
- **Gestor de plugins:** [lazy.nvim](https://github.com/folke/lazy.nvim) (se autoinstala)
- **Tecla líder (`<leader>`):** la **barra espaciadora**
- **Archivo único de configuración:** [`init.lua`](./init.lua)
- **Terminal recomendada:** [Warp](https://www.warp.dev/) (la config soporta transparencia/blur)

---

## Índice

1. [Requisitos](#1-requisitos)
2. [Instalación](#2-instalación)
3. [Qué incluye](#3-qué-incluye)
4. [Comandos de los plugins](#4-comandos-de-los-plugins)
5. [Comandos básicos de navegación](#5-comandos-básicos-de-navegación)
6. [Mantenimiento](#6-mantenimiento)
7. [Notas y pendientes](#7-notas-y-pendientes)

---

## 1. Requisitos

### Software base

| Herramienta | Para qué | Instalación (macOS / Homebrew) |
|---|---|---|
| **Neovim ≥ 0.12** | El editor | `brew install neovim` |
| **Git** | Clonar la config y los plugins | viene con Xcode CLT |
| **Node.js + npm** | LSP de TypeScript y `tree-sitter-cli` | `brew install node` o usar `nvm` |
| **ripgrep** (`rg`) | Búsqueda de texto en Telescope | `brew install ripgrep` |
| **fd** | Búsqueda rápida de archivos | `brew install fd` |
| **tree-sitter-cli** | Compilar los parsers de Treesitter | `npm install -g tree-sitter-cli` |
| **JetBrainsMono Nerd Font** | Iconos del árbol/tabs | `brew install --cask font-jetbrains-mono-nerd-font` |

### Específico del proyecto

| Herramienta | Para qué | Instalación |
|---|---|---|
| **Biome** | Formateo al guardar (`:w`) | Local del proyecto (`node_modules/.bin/biome`) o global `npm i -g @biomejs/biome` |
| **typescript-language-server** | LSP de TypeScript (lo instala **Mason** solo) | automático, o `npm i -g typescript-language-server typescript` |

> **Nerd Font:** después de instalarla, seleccioná `JetBrainsMono Nerd Font` como
> fuente de tu terminal (en Warp: *Settings → Appearance → Text → Font*).

> **`tree-sitter` bajo `nvm`:** si lo instalás con `npm -g` sobre una versión de Node de
> `nvm`, al cambiar de versión puede desaparecer del PATH. Si Treesitter se queja,
> reinstalalo con `npm install -g tree-sitter-cli` en la versión activa.

---

## 2. Instalación

### Paso a paso

1. **Hacé backup** de tu config actual de Neovim (si tenés una):

   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
   mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null
   ```

2. **Cloná este repositorio** directamente en la carpeta de config de Neovim:

   ```bash
   git clone <URL-DE-ESTE-REPO> ~/.config/nvim
   ```

   > Alternativa (si querés mantener el repo en otro lado): cloná donde quieras y creá un
   > symlink → `ln -s ~/dev/nvim-config ~/.config/nvim`

3. **Abrí Neovim:**

   ```bash
   nvim
   ```

   La primera vez, `lazy.nvim` se autoinstala y descarga todos los plugins. Vas a ver el
   panel de instalación. Esperá a que termine.

4. **Compilación de parsers de Treesitter:** se instalan solos al abrir un archivo de cada
   lenguaje. Si querés forzarlos: `:TSUpdate`.

5. **LSP de TypeScript:** **Mason** instala `typescript-language-server` automáticamente la
   primera vez (`ensure_installed`). Podés verlo con `:Mason`. Si preferís, instalalo global:
   `npm i -g typescript-language-server typescript`.

6. **Listo.** Reiniciá Neovim y abrí un proyecto.

### Verificación rápida

```vim
:checkhealth        " diagnóstico general
:Lazy               " ver el estado de los plugins
:Mason              " ver los servidores LSP instalados
:LspInfo            " ver el LSP attachado al buffer actual
```

---

## 3. Qué incluye

### Opciones del editor

| Opción | Valor | Qué hace |
|---|---|---|
| `mapleader` | `espacio` | Prefijo de los atajos personalizados |
| `number` + `relativenumber` | `true` | Número actual + distancias relativas (saltar con `10j`/`5k`) |
| `scrolloff` | `8` | Mantiene 8 líneas de contexto arriba/abajo del cursor |
| `ignorecase` + `smartcase` | `true` | Búsquedas insensibles a mayúsculas, salvo que escribas una |
| `termguicolors` | `true` | Colores reales (necesario para la transparencia) |
| `signcolumn` | `yes` | Columna fija para git/diagnósticos (evita saltos) |
| `expandtab`, `shiftwidth=2`, `tabstop=2` | — | Indentación con 2 espacios |
| `smartindent` | `true` | Indentación automática inteligente |
| `undofile` | `true` | Historial de undo persistente entre sesiones |
| `path += **` / `wildmenu` / `wildignore` | — | `:find` recursivo, menú de comandos, ignora `node_modules`, `Pods`, `.git`, `android/build` |

### Plugins instalados

| Plugin | Qué hace |
|---|---|
| **lazy.nvim** | Gestor de plugins (autoinstalable) |
| **telescope.nvim** *(rama `master`)* | Buscador fuzzy de archivos, texto, buffers, etc. |
| **gitsigns.nvim** | Cambios de git en el margen (estilo VSCode) |
| **nvim-treesitter** *(rama `main`)* | Resaltado de sintaxis real basado en la estructura del código |
| **nvim-cmp** | Autocompletado (LSP + buffer + path + snippets) |
| **neo-tree.nvim** | Explorador de archivos en árbol (panel derecho) |
| **nvim-autopairs** | Auto-cierra `()`, `{}`, `[]`, `""` |
| **lualine.nvim** | Barra de estado informativa |
| **conform.nvim** | Formateo con **Biome** al guardar |
| **bufferline.nvim** | Pestañas de buffers arriba |
| **nvim-lspconfig + mason** | LSP de TypeScript (`ts_ls`): ir a definición, tipos, errores en vivo, rename |
| **toggleterm.nvim** | Terminal integrado dentro de Neovim |

### Transparencia (blur de Warp)

Al final de `init.lua`, la función `make_transparent()` pone el fondo en `none` para varios
grupos de resaltado (Normal, flotantes, Telescope, neo-tree). Así el blur/opacidad de Warp se
ve por detrás. Se reaplica sola al cambiar de colorscheme.

---

## 4. Comandos de los plugins

> `<leader>` = **barra espaciadora**. Por ejemplo, `<leader>ff` significa `espacio` + `f` + `f`.

### Telescope — buscador fuzzy

| Atajo | Acción |
|---|---|
| `<leader>ff` | Buscar archivos por nombre |
| `<leader>fg` | Buscar texto en todo el proyecto (grep) |
| `<leader>fb` | Saltar entre buffers abiertos |
| `<leader>fr` | Archivos recientes |
| `<leader>fh` | Buscar en la ayuda de Neovim |
| `<leader>gs` | Archivos modificados (git status) |
| `<leader>gc` | Commits del proyecto (git log) |

Dentro del buscador: `Ctrl-n` / `Ctrl-p` (o flechas) para moverse · `Enter` abre · `Esc` cierra.

### gitsigns — cambios de git

| Atajo | Acción |
|---|---|
| `]c` / `[c` | Saltar al siguiente / anterior cambio (hunk) |
| `<leader>gp` | Previsualizar el cambio (popup) |
| `<leader>gr` | Deshacer ese bloque de cambios |
| `<leader>gb` | Ver `git blame` de la línea |

### neo-tree — explorador de archivos

| Atajo / tecla | Acción |
|---|---|
| `<leader>e` | Abrir / cerrar el árbol |
| `Enter` | Abrir archivo / expandir carpeta |
| `a` | Crear archivo (terminá con `/` para carpeta) |
| `d` / `r` | Borrar / renombrar |
| `c` / `x` / `p` | Copiar / cortar / pegar |
| `H` | Mostrar / ocultar archivos ocultos |
| `<` / `>` | Achicar / agrandar el panel |
| `Ctrl-w h` | Saltar del árbol al código |
| `q` | Cerrar el árbol |

### bufferline — pestañas de buffers

| Atajo | Acción |
|---|---|
| `Shift-l` | Buffer siguiente |
| `Shift-h` | Buffer anterior |
| `<leader>bd` | Cerrar el buffer actual (sin romper el layout) |

### LSP de TypeScript (`ts_ls`)

Disponibles al abrir un archivo `.ts` / `.tsx` / `.js`:

| Atajo | Acción |
|---|---|
| `gd` | Ir a la definición |
| `gD` | Ir a la declaración |
| `gi` | Ir a la implementación |
| `gr` | Ver referencias |
| `K` | Ver tipos / documentación (hover) |
| `<leader>rn` | Renombrar símbolo en todo el proyecto |
| `<leader>ca` | Code actions (fixes rápidos) |
| `[d` / `]d` | Diagnóstico anterior / siguiente |
| `<leader>ld` | Ver el diagnóstico (error) bajo el cursor |

### nvim-cmp — autocompletado

| Tecla (en modo inserción) | Acción |
|---|---|
| `Tab` / `Shift-Tab` | Bajar / subir en el menú de sugerencias |
| `Enter` | Confirmar la sugerencia |
| `Ctrl-Espacio` | Forzar que aparezca el menú |

Fuentes: **LSP** (tipos/métodos reales), palabras del buffer, rutas y snippets.

### conform — formateo con Biome

| Atajo | Acción |
|---|---|
| *(al guardar `:w`)* | Formatea automáticamente con `biome check --write` |
| `<leader>cf` | Formatear manualmente (normal o selección visual) |

Hace **formato + organiza imports + fixes seguros de lint**, respetando el `biome.json` del
proyecto. Usa el binario local de `node_modules/.bin/biome`.

### toggleterm — terminal integrado

| Atajo | Acción |
|---|---|
| `Ctrl-\` | Abrir / cerrar el terminal |
| `<leader>tf` | Terminal flotante |
| `<leader>th` | Terminal horizontal |

Dentro del terminal: `Esc` o `Ctrl-\` para volver al editor.

### Funcionan solos (sin atajos)

- **nvim-treesitter** → mejor resaltado de sintaxis.
- **nvim-autopairs** → cierra paréntesis/llaves/comillas automáticamente.
- **lualine** → barra de estado (modo, archivo, rama de git, posición).

---

## 5. Comandos básicos de navegación

> Recordatorio de Vim para quien viene de otros editores.

### Modos

| Tecla | Acción |
|---|---|
| `Esc` | Volver al modo normal (botón de pánico) |
| `i` / `a` | Insertar antes / después del cursor |
| `v` / `V` | Selección visual (carácter / línea) |
| `:` | Modo comando |

### Moverse

| Comando | Acción |
|---|---|
| `h` `j` `k` `l` | Izquierda / abajo / arriba / derecha |
| `w` / `b` | Saltar palabra adelante / atrás |
| `0` / `$` | Inicio / fin de la línea |
| `gg` / `G` | Inicio / final del archivo |
| `Ctrl-d` / `Ctrl-u` | Bajar / subir media pantalla |
| `10j` / `5k` | Bajar 10 / subir 5 líneas (números relativos) |
| `{` / `}` | Saltar entre bloques de código |
| `%` | Saltar al paréntesis/llave que abre o cierra |
| `Ctrl-o` / `Ctrl-i` | Retroceder / avanzar en el historial de saltos |

### Buscar

| Comando | Acción |
|---|---|
| `/texto` + `Enter` | Buscar hacia adelante (`n` siguiente, `N` anterior) |
| `?texto` + `Enter` | Buscar hacia atrás |
| `*` | Buscar la palabra bajo el cursor |

### Editar

| Comando | Acción |
|---|---|
| `dd` / `yy` / `p` | Cortar / copiar / pegar línea |
| `u` / `Ctrl-r` | Deshacer / rehacer |
| `cw` | Cambiar palabra |
| `>>` / `<<` | Indentar / desindentar |

### Archivos y ventanas

| Comando | Acción |
|---|---|
| `:w` | Guardar (formatea con Biome) |
| `:q` / `:q!` | Cerrar / cerrar sin guardar |
| `:wq` | Guardar y cerrar |
| `Ctrl-w h/j/k/l` | Moverse entre ventanas (splits) |
| `:split` / `:vsplit` | Dividir horizontal / vertical |

---

## 6. Mantenimiento

| Comando | Para qué |
|---|---|
| `:Lazy` | Panel del gestor de plugins |
| `:Lazy sync` | Instalar / actualizar / limpiar plugins |
| `:Mason` | Gestionar servidores LSP |
| `:LspInfo` | Ver el LSP attachado al buffer actual |
| `:checkhealth` | Diagnóstico general de Neovim |
| `:checkhealth nvim-treesitter` | Ver parsers instalados |
| `:TSUpdate` | Actualizar parsers de Treesitter |
| `:ConformInfo` | Ver el estado del formateador (Biome) |

### Ramas fijadas a mano (importante)

Dos plugins quedaron en ramas específicas por compatibilidad con Neovim 0.12. Si tras una
actualización quedan raros, se reendereza desde la terminal:

```bash
# Treesitter → rama main
cd ~/.local/share/nvim/lazy/nvim-treesitter && git checkout main && git pull

# Telescope → rama master
cd ~/.local/share/nvim/lazy/telescope.nvim && git checkout master && git pull
```

---

## 7. Notas y pendientes

- **Treesitter rama `main`:** usa la API nueva (`require("nvim-treesitter").install({...})` +
  `vim.treesitter.start`). Por eso Telescope va en `master` (la `0.1.x` usaba una API vieja
  de Treesitter ya removida).
- **Formateo:** el formateo del LSP está **desactivado** a propósito para que **Biome** sea
  el único formateador y no haya conflictos al guardar.
- **Ideas a futuro:** colorscheme con transparencia (ej. `solarized-osaka`, `tokyonight`),
  `indent-blankline` (guías de indentación), `which-key` (popup de atajos), `trouble.nvim`
  (lista de errores).

---

<p align="center"><sub>Hecho sobre Neovim · <code>&lt;leader&gt;</code> = espacio</sub></p>
