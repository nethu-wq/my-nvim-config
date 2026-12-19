# Setup Guide

Everything you need to install before cloning and running this Neovim config.

---

## 1. Neovim (0.12 or later)

The Spring Boot plugin needs 0.12+. To upgrade an existing install: `winget upgrade Neovim.Neovim`

```
winget install Neovim.Neovim
```

Or download the latest release from https://github.com/neovim/neovim/releases

---

## 2. Git

```
winget install Git.Git
```

---

## 3. A Nerd Font

Icons and symbols won't render without one.

1. Go to https://www.nerdfonts.com/font-downloads
2. Download any font you like (JetBrainsMono or CascadiaCode are good picks)
3. Extract and install the font files (right-click → Install)
4. Set the font in your terminal (Windows Terminal: Settings → your profile → Font face)

---

## 4. A C Compiler (for Treesitter)

Treesitter needs to compile parsers. Install LLVM:

```
winget install LLVM.LLVM
```

After installing, make sure `clang` is on your PATH by restarting your terminal and running:

```
clang --version
```

The `tree-sitter` CLI that drives the build is installed by Mason automatically. Don't rely on `npm install -g tree-sitter-cli`: Neovim picks npm's extensionless shell script, which Windows can't run, and parser installs fail with `ENOENT`.

---

## 5. ripgrep and fd (for search)

Used by the fuzzy finder and grep features.

```
winget install BurntSushi.ripgrep.MSVC
winget install sharkdp.fd
```

---

## 6. Node.js (for TypeScript/JavaScript LSP)

Required for the TypeScript and JavaScript language server to work (autocompletion, errors, go-to-definition in JS/TS files).

```
winget install OpenJS.NodeJS
```

---

## 7. Java JDK 25 + Maven (for the Java workflow)

Required for Java autocompletion, error checking, and the built-in Maven commands (`<leader>mb`, `<leader>mn` etc). Skip this if you're not doing Java development.

```
winget install Microsoft.OpenJDK.25
winget install Apache.Maven
```

The config looks for JDK 25 under `C:\Program Files` (Microsoft, Eclipse Adoptium or Oracle builds all work) and runs jdtls on it.

Gradle is optional: projects with a `gradlew.bat` wrapper (every Spring Initializr project has one) use that, and Maven projects with `mvnw.cmd` use their wrapper too.

After installing, verify both are on your PATH:

```
java --version
mvn --version
```

---

## 7b. Spring Boot (optional)

Nothing extra to install by hand:

- The Spring Boot language server (`vscode-spring-boot-tools`) and the XML server for `pom.xml` (`lemminx`) are installed by Mason on first launch. Check with `:Mason`, then restart Neovim once they are done.
- `curl` and `tar`, used by the Spring Initializr wizard (`<leader>jn`) and the HTTP client, ship with Windows 10/11.

One-time step for the test panel (neotest), run inside Neovim:

```
:NeotestJava setup
```

Optional, for the database UI (`<leader>D`): install the command-line client of the database you use (`psql`, `mysql`, `sqlite3`...) so vim-dadbod can connect.

Troubleshooting: `:checkhealth spring_boot`, and the server log at `%LOCALAPPDATA%\nvim-data\spring-boot-ls.log`.

---

## 8. Python (for Python LSP and linting)

```
winget install Python.Python.3.12
```

---

## 9. Claude CLI (for `<leader>ac` Claude Code integration)

Follow the install instructions at https://claude.ai/code

After installing, make sure `claude` works in your terminal:

```
claude --version
```

---

## Installing the Config

Once everything above is installed, restart your terminal, then:

```
git clone https://github.com/nethu-wq/my-nvim-config.git "%LOCALAPPDATA%\nvim"
nvim
```

On first launch, lazy.nvim will automatically download and install all plugins. This takes a minute or two. After it finishes, restart Neovim and everything should be working.

Mason will also install LSP servers, linters, and formatters automatically in the background on first launch.

---

## Ubuntu / WSL

The same config runs on Ubuntu, including inside WSL. The Maven, Gradle and Spring keymaps pick
`./mvnw` / `./gradlew` and `sh` there instead of `mvnw.cmd` / `cmd.exe`, and JDK 25 is looked up
in `/usr/lib/jvm`.

Install WSL from an admin PowerShell (`wsl --install`, restart, then `wsl --install -d Ubuntu`),
then run this inside Ubuntu:

```bash
sudo apt update
sudo apt install -y git curl wget unzip tar gzip build-essential \
  ripgrep fd-find python3 python3-pip python3-venv python-is-python3 \
  maven pandoc poppler-utils wslu
mkdir -p ~/.local/bin
ln -sf "$(command -v fdfind)" ~/.local/bin/fd

# Neovim 0.12+ (apt's is too old)
curl -fLo /tmp/nvim.tar.gz https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64 && sudo tar -C /opt -xzf /tmp/nvim.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

# Node.js 22 and JDK 25
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs openjdk-25-jdk

# lazygit
LG=$(curl -s https://api.github.com/repos/jesseduffield/lazygit/releases/latest | grep -Po '"tag_name": *"v\K[^"]*')
curl -fLo /tmp/lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LG}/lazygit_${LG}_Linux_x86_64.tar.gz"
tar -xf /tmp/lazygit.tar.gz -C /tmp lazygit && sudo install /tmp/lazygit /usr/local/bin

# WSL only: Windows clipboard, and WezTerm pane navigation from nvim
curl -fLo /tmp/win32yank.zip https://github.com/equalsraf/win32yank/releases/latest/download/win32yank-x64.zip
unzip -p /tmp/win32yank.zip win32yank.exe > ~/.local/bin/win32yank.exe && chmod +x ~/.local/bin/win32yank.exe
ln -sf "/mnt/c/Program Files/WezTerm/wezterm.exe" ~/.local/bin/wezterm

# Claude CLI
curl -fsSL https://claude.ai/install.sh | bash

grep -q '.local/bin' ~/.bashrc || echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

Then, in a new terminal:

```bash
git clone https://github.com/nethu-wq/my-nvim-config.git ~/.config/nvim
nvim    # then :Lazy restore, :Mason, :checkhealth
```

On WSL the font is the one set in the Windows terminal (WezTerm), so nothing to install there.
Keep projects in the Linux home (`~/projects`), not under `/mnt/c`: jdtls is very slow across that boundary.

---

## Keybinds

Check `vim-shorts.md` in this repo for a full list of keybinds and shortcuts.
