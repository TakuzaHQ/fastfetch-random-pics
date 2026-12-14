#!/usr/bin/env fish
# Remove backgrounds from every picture in a folder and put the results in fastfetch's picture folder.
# Usage: nobg.fish [folder] [model]
# Defaults: folder = ~/Pictures, model = u2netp

set src $argv[1]
test -z "$src"; and set src $HOME/Pictures

set model $argv[2]
test -z "$model"; and set model u2netp

set out $HOME/.config/fastfetch/images
mkdir -p $out

set count 0
for f in $src/*.{jpg,jpeg,png,webp,JPG,JPEG,PNG,WEBP}
    test -f "$f"; or continue
    set name (string replace -r '\.[^.]*$' '' (basename "$f"))
    if test -f "$out/$name.png"
        echo "skip (already added): $name"
        continue
    end
    echo "processing: "(basename "$f")
    if rembg i -m $model "$f" "$out/$name.png"
        set count (math $count + 1)
    else
        rm -f "$out/$name.png"
        echo "FAILED: $f"
    end
end

echo "Done. $count picture(s) added to $out"
