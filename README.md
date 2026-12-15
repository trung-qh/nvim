# Neovim Configuration

Personal Neovim configuration built for **Neovim 0.11+** using `lazy.nvim`, native LSP (`vim.lsp.config`), `mason.nvim`, `blink.cmp`, `nvim-treesitter`, `telescope.nvim`, `lualine.nvim`, and `bufferline.nvim`.

## Requirements

- **Neovim >= 0.11** (tested on v0.13.0)
- **Git**, **curl**, **unzip**, **tar**, **gzip**
- **C compiler** (`gcc` or `clang`) and **`tree-sitter-cli`** (for Treesitter parsers)
- **ripgrep** (`rg`, for Telescope live grep)
- **Node.js & npm** (for Mason: `ts_ls`, `pyright`, `jsonls`)
- **JDK** & **`jdtls`** (for Java)
- **Rust / Cargo** (for Rust projects)
- A [Nerd Font](https://www.nerdfonts.com/) configured in your terminal for icons

---

## Installation

### 1. Clone this config

```sh
git clone <your-repo-url> ~/.config/nvim
```

### 2. Install platform dependencies

#### macOS (Homebrew)

```sh
brew install neovim git ripgrep node openjdk jdtls tree-sitter-cli
```

Symlink OpenJDK so macOS's `/usr/bin/java` finds it (or add `/opt/homebrew/opt/openjdk/bin` to `PATH`):

```sh
sudo ln -sfn /opt/homebrew/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
```

#### Arch Linux

```sh
sudo pacman -S neovim git curl unzip tar gcc ripgrep fd nodejs npm python jdk-openjdk tree-sitter-cli
```

Optional extras:
- Clipboard: `sudo pacman -S wl-clipboard` (Wayland) or `sudo pacman -S xclip` (X11)
- Java LSP: install `jdtls` from the AUR (e.g. `yay -S jdtls`)

#### Amazon Linux 2023 (AL2023)

Install system dependencies:

```sh
sudo dnf install -y git curl unzip tar gzip gcc gcc-c++ ripgrep nodejs npm python3 java-21-amazon-corretto-devel
```

Install **Neovim >= 0.11** from the official Linux release tarball (`x86_64` or `arm64`):

```sh
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
echo 'export PATH="/opt/nvim-linux-x86_64/bin:$PATH"' >> ~/.bashrc
```

Install `tree-sitter-cli` (via Cargo or [GitHub releases](https://github.com/tree-sitter/tree-sitter/releases)):

```sh
cargo install --locked tree-sitter-cli
```

#### Amazon Linux 2 (AL2)

AL2 ships with **glibc 2.26** and **GCC 7.3**, which is too old for modern Neovim, Node 18+, `blink.cmp` prebuilt Rust binaries, and most Mason LSP binaries.

Recommended workaround: install [Homebrew on Linux](https://brew.sh/) (bundles its own newer glibc) or Nix, then install the toolchain through it:

```sh
brew install neovim git ripgrep node openjdk jdtls tree-sitter-cli
```

If you cannot use Homebrew/Nix on AL2, you will need to build Neovim from source and set `fuzzy = { implementation = "lua" }` in `lua/plugins/completion.lua`.

---

### 3. Launch Neovim

```sh
nvim
```

On first launch:
1. `lazy.nvim` bootstraps and installs all plugins.
2. `mason-lspconfig` automatically installs LSP servers (`lua_ls`, `ts_ls`, `pyright`, `rust_analyzer`, `clangd`, `marksman`, `jsonls`, `taplo`).
3. `nvim-treesitter` compiles and installs language parsers (if `tree-sitter` CLI is on `PATH`).

---

## Keymaps Overview (`<leader>` = `Space`)

| Category | Keymap | Action |
| --- | --- | --- |
| **Files** | `<leader>e` | Toggle file explorer (`nvim-tree`) |
| | `<leader>ff` | Find files (Telescope) |
| | `<leader>fg` | Search text (Telescope live grep) |
| **Buffers** | `Shift+Left` / `Shift+Right` | Previous / next buffer |
| | `<leader>bd` | Close buffer (keeps window layout) |
| | `<leader>bo` | Close other buffers |
| | `<leader>bp` | Pin / unpin buffer |
| **Windows** | `<leader>Arrow` | Move between splits |
| **LSP** | `gd` / `<leader>ld` | Go to definition (Telescope) |
| | `gD` | Go to declaration |
| | `K` | Hover docs |
| | `grr` / `<leader>lr` | References (Telescope) |
| | `gri` / `<leader>li` | Implementations (Telescope) |
| | `grt` / `<leader>lt` | Type definitions (Telescope) |
| | `gO` / `<leader>ls` | Document symbols (Telescope) |
| | `<leader>lw` | Workspace symbols (Telescope) |
| | `<leader>ln` | Rename symbol |
| | `<leader>la` | Code action |
| | `<leader>lf` | Format buffer |
| | `<leader>le` | Line diagnostics float |
| | `<leader>lq` | Workspace diagnostics (Telescope) |
