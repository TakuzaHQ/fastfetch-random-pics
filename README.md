# fastfetch-random-pics

A random picture in [fastfetch](https://github.com/fastfetch-cli/fastfetch) every time you open a terminal, plus a script that removes picture backgrounds and adds them for you.

**Credit:** fastfetch was created by [Linus Dierheimer](https://github.com/LinusDierheimer) and is developed by [Carter Li](https://github.com/CarterLi) and contributors, in the [fastfetch-cli/fastfetch](https://github.com/fastfetch-cli/fastfetch) repository (MIT license). This repo is only a setup on top of it.

- [1. Install plain fastfetch](#1-install-plain-fastfetch)
- [2. Make it look like mine](#2-make-it-look-like-mine)
- [3. Choose your pictures](#3-choose-your-pictures)
- [4. Fix a bad background removal](#4-fix-a-bad-background-removal)

## 1. Install plain fastfetch

Arch Linux:

```sh
sudo pacman -Syu fastfetch
```

Ubuntu 25.04 and newer:

```sh
sudo apt update
sudo apt install fastfetch
```

Ubuntu 24.04 (fastfetch is not in its repositories, so use the PPA):

```sh
sudo add-apt-repository ppa:zhangsongcui3371/fastfetch
sudo apt update
sudo apt install fastfetch
```

Run it:

```sh
fastfetch
```

That is the default look. You can stop here if that is all you want.

## 2. Make it look like mine

This is how it looks, in two terminals with two random pictures:

![fastfetch with a random picture in two terminals](screenshot.png)

The shell prompt and terminal colors in the screenshot are my own theme and are not part of this setup.

You need the fish shell, a terminal that can show images (I use kitty), a Nerd Font for the icons, and [rembg](https://github.com/danielgatis/rembg) to remove backgrounds.

Arch Linux:

```sh
sudo pacman -Syu git fish kitty python-pipx ttf-jetbrains-mono-nerd
pipx install "rembg[cpu,cli]"
```

Ubuntu:

```sh
sudo apt update
sudo apt install git fish kitty pipx
pipx install "rembg[cpu,cli]"
```

On Ubuntu, also install a font from [nerdfonts.com](https://www.nerdfonts.com/font-downloads) and select it in your terminal.

Download and install. This replaces your fastfetch config and `fastfetch` fish function, so existing ones are saved first as `.bak`. Run these in **fish** (type `fish`):

```sh
git clone https://github.com/TakuzaHQ/fastfetch-random-pics.git
cd fastfetch-random-pics
mkdir -p ~/.config/fastfetch/images ~/.config/fastfetch/ascii ~/.config/fish/functions ~/bin
cp --backup=simple --suffix=.bak config.jsonc ~/.config/fastfetch/
cp --backup=simple --suffix=.bak ascii/arch.txt ~/.config/fastfetch/ascii/
cp --backup=simple --suffix=.bak functions/fastfetch.fish ~/.config/fish/functions/
cp --backup=simple --suffix=.bak bin/nobg.fish ~/bin/
fish_add_path ~/.local/bin
echo fastfetch >> ~/.config/fish/config.fish
```

Make fish your shell, then log out and back in:

```sh
chsh -s (command -v fish)
```

Every new terminal now runs fastfetch with a random picture.

## 3. Choose your pictures

Pictures live in `~/.config/fastfetch/images`.

### Use my pictures

```sh
cp images/* ~/.config/fastfetch/images/
```

### Use your own

Put them in a folder, then run:

```sh
~/bin/nobg.fish ~/Pictures/new
```

It removes each background and saves the result straight into `~/.config/fastfetch/images`. Your originals are not changed, and pictures already added are skipped. The first run downloads the model.

A second argument picks another model, for example `isnet-anime` for anime art:

```sh
~/bin/nobg.fish ~/Pictures/new isnet-anime
```

With no pictures at all, you get the ASCII logo.

## 4. Fix a bad background removal

1. Upload the original to [Pixelcut's background remover](https://www.pixelcut.ai/background-remover), or another tool you trust. These sites receive your picture, so don't upload private photos.
2. Download the result as a PNG.
3. Copy it into the folder by hand, replacing the bad one (use the same name):

```sh
cp ~/Downloads/picture.png ~/.config/fastfetch/images/
```

## About the pictures

The pictures in `images/` belong to their original creators and rights holders. I did not make them. If one is yours and you want it removed, open an issue.
