set -eu
mkdir -p work/bg work/full outputs
clang -O2 -fobjc-arc -framework AppKit -framework CoreGraphics v3/background.m -o work/bggen
work/bggen
blender -b -t 6 --python-exit-code 1 -P v3/film.py
ffmpeg -y -v error -framerate 30 -i work/bg/%03d.jpg -framerate 30 -i work/full/%03d.png -i outputs/Reference-52-82.mp4 -filter_complex '[1:v]format=rgba,scale=720:1280:flags=lanczos[fg];[0:v][fg]overlay=shortest=1,setsar=1[v]' -map '[v]' -map 2:a:0 -c:a copy -c:v libx264 -preset fast -crf 16 -pix_fmt yuv420p -t 30 -movflags +faststart outputs/LemonSolo-V2.mp4
