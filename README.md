# fetch-pics

A random picture in [fastfetch](https://github.com/fastfetch-cli/fastfetch) every time you open a terminal, plus a script that removes picture backgrounds in bulk so you can add new ones fast.

## How it works

- `functions/fastfetch.fish` wraps `fastfetch`: it picks a random picture from `~/.config/fastfetch/images` and uses it as the logo. With no pictures, you get the ASCII logo.
- Calling `fastfetch` in `config.fish` runs it in every new terminal.
- `bin/nobg.fish` runs [rembg](https://github.com/danielgatis/rembg) on every picture in a folder.

## Requirements

Fish, fastfetch, a Nerd Font and a terminal that can show images (I use kitty).

Arch Linux:

```sh
sudo pacman -S --needed fish fastfetch kitty python-pipx
pipx install "rembg[cpu,cli]"
```

## Install

This replaces your fastfetch config and `fastfetch` fish function, so existing ones are backed up first (`.bak`).

```sh
git clone https://github.com/TakuzaHQ/fetch-pics.git
cd fetch-pics
mkdir -p ~/.config/fastfetch/images ~/.config/fastfetch/ascii ~/.config/fish/functions ~/bin
cp --backup=simple --suffix=.bak config.jsonc ~/.config/fastfetch/
cp --backup=simple --suffix=.bak ascii/arch.txt ~/.config/fastfetch/ascii/
cp --backup=simple --suffix=.bak functions/fastfetch.fish ~/.config/fish/functions/
cp --backup=simple --suffix=.bak bin/nobg.fish ~/bin/
echo fastfetch >> ~/.config/fish/config.fish
```

Open a new fish terminal.

## Add pictures

```sh
~/bin/nobg.fish ~/Pictures/new          # results go to ~/Pictures/new/nobg
cp ~/Pictures/new/nobg/*.png ~/.config/fastfetch/images/
```

Pictures you already processed are skipped. A second argument picks the rembg model (default `u2netp`, small and fast), for example `isnet-anime` for anime art:

```sh
~/bin/nobg.fish ~/Pictures/new isnet-anime
```

The first run downloads the model.

No pictures are included: use your own.
