# Neovim config

Personal Neovim configuration managed with
[lazy.nvim](https://github.com/folke/lazy.nvim).

## Install on Linux

The config requires Neovim 0.11 or newer and Git. A C compiler and `make` are
recommended for Treesitter parsers and the optional native Telescope sorter.

On Debian or Ubuntu, install the supporting command-line tools with:

```sh
sudo apt install git curl unzip build-essential ripgrep
```

For system clipboard integration, install `wl-clipboard` on Wayland or `xclip`
on X11. A Nerd Font is recommended for the icons.

Back up an existing config, then clone this repository:

```sh
mv ~/.config/nvim ~/.config/nvim.backup
git clone https://github.com/Sao-Ali/nvim-config.git ~/.config/nvim
nvim
```

On first launch, lazy.nvim installs the plugins and Mason installs the configured
language servers and developer tools. Some web language servers also require
Node.js and npm. Run `:checkhealth`, `:Lazy`, and `:Mason` if a tool does not
install automatically.
