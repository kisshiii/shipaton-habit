#!/bin/bash
# アニメの HTML から数コマだけ描いて、横に並べた1枚にする(render.sh で全部描く前に、字幕の重なりを確かめる)。
#
#   bash tools/video/anim/preview.sh <アニメの.html> <出力.jpg> <秒> [秒 ...]
#   bash tools/video/anim/preview.sh tools/video/anim/real-diary.html /tmp/sheet.jpg 0 1 2.5 4 6 7 8.5 10.5
#
# - 0秒目は必ず入れる(最初の一言が0秒目から見えているか)
# - 一度に描くのは6コマまで。固まったコマは60秒で打ち切る
set -eu
HTML=$(cd "$(dirname "$1")" && pwd)/$(basename "$1"); OUT=$2; shift 2
[ $# -gt 0 ] || { echo "秒を1つ以上指定" >&2; exit 1; }
DIR=$(dirname "$HTML"); ROOT=$(cd "$(dirname "$0")/../../.." && pwd); D=$(mktemp -d)
trap 'rm -rf "$D"' EXIT
[ -f "$DIR/icon.png" ] || cp "$ROOT/app/assets/images/icon.png" "$DIR/icon.png"
export HTML D
printf '%s\n' "$@" | xargs -P 6 -n 1 bash -c '
  t=$1; P=$(mktemp -d)
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --hide-scrollbars \
    --user-data-dir="$P" --allow-file-access-from-files --force-device-scale-factor=1 --window-size=1080,1920 \
    --virtual-time-budget=1500 --screenshot="$D/$t.png" "file://$HTML?t=$t" 2>/dev/null & pid=$!
  for s in $(seq 1 60); do kill -0 $pid 2>/dev/null || break; sleep 1; done
  kill $pid 2>/dev/null; rm -rf "$P"; true' _
ins=(); fl=""; st=""; n=0
for t in "$@"; do
  [ -s "$D/$t.png" ] || { echo "$t 秒のコマが描けなかった" >&2; exit 1; }
  ins+=(-i "$D/$t.png"); fl="$fl[$n]scale=270:-1[v$n];"; st="$st[v$n]"; n=$((n + 1))
done
if [ $n -eq 1 ]; then ffmpeg -y -v error "${ins[@]}" -vf scale=540:-1 "$OUT"
else ffmpeg -y -v error "${ins[@]}" -filter_complex "${fl}${st}hstack=$n" "$OUT"; fi
echo "→ $OUT"
