#!/usr/bin/env fish
# Remove backgrounds from all images in a folder.
# Usage: nobg.fish [folder] [model]
# Defaults: folder = ~/Pictures, model = u2netp

set src $argv[1]
if test -z "$src"
    set src $HOME/Pictures
end

set model $argv[2]
if test -z "$model"
    set model u2netp
end

set out "$src/nobg"
mkdir -p "$out"

set count 0
for f in $src/*.{jpg,jpeg,png,webp,JPG,JPEG,PNG,WEBP}
    test -f "$f"; or continue
    set name (string replace -r '\.[^.]*$' '' (basename "$f"))
    if test -f "$out/$name.png"
        echo "skip (already done): $name"
        continue
    end
    echo "processing: "(basename "$f")
    if rembg i -m $model "$f" "$out/$name.png"
        set count (math $count + 1)
    else
        echo "FAILED: $f"
    end
end

echo "Done. $count image(s) saved to $out"
