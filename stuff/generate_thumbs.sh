#!/bin/sh

w=150
h=150
in_dir=$1
out_dir=$2
if ! [ -d "$in_dir" ] || ! [ -d "$out_dir" ]; then
    exit 1
fi

for f in "$in_dir/"*; do
    out="${f##*/}" # remove dir
    out="${out%.*}" # remove ext
    out="${out_dir}/${out}_${w}_${h}" #
    if [ -f "$out" ]; then continue; fi
    echo $f
    ffmpeg -i "$f" -vf 'scale=w='$w':h='$h -y -f rawvideo -pix_fmt bgra -c:v rawvideo -frames:v 1 -loglevel quiet "$out"
done
