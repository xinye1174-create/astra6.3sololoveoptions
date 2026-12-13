set -eu
mkdir -p frames
clang -O2 -fobjc-arc -framework AppKit -framework AVFoundation -framework CoreMedia -framework CoreVideo -framework CoreGraphics render.m -o render
./render
python3 movie.py
