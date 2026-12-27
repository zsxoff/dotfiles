# zsxoff dotfiles

My personal collection of settings for transfer between systems. Most likely you don't
need this.

To set up the configuration, run the commands from the root of the repository.

- [zsxoff dotfiles](#zsxoff-dotfiles)
  - [Before installation](#before-installation)
  - [Any OS](#any-os)
    - [Zsh](#zsh)
    - [Alacritty](#alacritty)
    - [Kitty](#kitty)
    - [Neovim](#neovim)
    - [Zed](#zed)
    - [VS Code](#vs-code)
  - [Linux](#linux)
    - [Fonts](#fonts)
    - [Xresources](#xresources)
    - [Xsettingsd](#xsettingsd)
    - [Sway](#sway)
    - [Waybar](#waybar)
    - [Rofi](#rofi)
    - [River](#river)
    - [Labwc](#labwc)
  - [License](#license)

## Before installation

```bash
mkdir -p "$HOME/.config"
```

## Any OS

### Zsh

```bash
ln -s "$PWD/.zshrc" "$HOME/.zshrc"
```

### Alacritty

```bash
ln -s "$PWD/alacritty" "$HOME/.config/alacritty"
```

### Kitty

```bash
ln -s "$PWD/kitty" "$HOME/.config/kitty"
```

### Neovim

```bash
ln -s "$PWD/nvim" "$HOME/.config/nvim"
```

### Zed

```bash
ln -s "$PWD/zed" "$HOME/.config/zed"
```

### VS Code

Linux:

```bash
mkdir -p "$HOME/.config/Code/User"
```

```bash
ln -s "$PWD/Code/User/settings.json" "$HOME/.config/Code/User/settings.json"
```

macOS:

```bash
mkdir -p "$HOME/Library/Application Support/Code/User"
```

```bash
ln -s "$PWD/Code/User/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
```

## Linux

### Fonts

```bash
ln -s "$PWD/.fonts.conf" "$HOME/.fonts.conf"
```

### Xresources

```bash
ln -s "$PWD/.Xresources" "$HOME/.Xresources"
```

### Xsettingsd

```bash
ln -s "$PWD/.xsettingsd" "$HOME/.xsettingsd"
```

### Sway

```bash
ln -s "$PWD/sway" "$HOME/.config/sway"
```

### Waybar

```bash
ln -s "$PWD/waybar" "$HOME/.config/waybar"
```

### Rofi

```bash
ln -s "$PWD/rofi" "$HOME/.config/rofi"
```

### River

```bash
ln -s "$PWD/river" "$HOME/.config/river"
```

### Labwc

```bash
ln -s "$PWD/labwc" "$HOME/.config/labwc"
```

## License

[![License: Unlicense](https://img.shields.io/badge/License-Unlicense-green.svg)](https://unlicense.org/)

This project is licensed under the terms of the [Unlicense](https://unlicense.org/) (see [LICENSE](https://github.com/zsxoff/dotfiles/blob/main/LICENSE) file).
