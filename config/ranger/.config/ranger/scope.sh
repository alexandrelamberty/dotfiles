#!/usr/bin/env bash
# Preview of the selected file, called by Ranger.
#
# Exit codes: 0 or 5 show the output, 6 shows the image written to $4,
# 7 shows the file itself as an image, 1 shows nothing.
#
# The programs come with the "ranger" entry of the Ansible catalogue. A missing
# one falls through to the type of the file. Nothing here may open a window.

set -o noglob -o nounset -o pipefail

file=$1 width=$2 cache=$4 images=$5
name=${file##*/}
ext=${name##*.}
ext=${ext,,}
mime=$(file --dereference --brief --mime-type -- "$file")

has() { command -v "$1" >/dev/null 2>&1; }

# Pictures
if [[ $images == True ]]; then
  case $mime in
    image/svg*) rsvg-convert --width 1200 --keep-aspect-ratio --output "$cache" -- "$file" && exit 6 ;;
    image/*) exit 7 ;;
    video/*) ffmpeg -loglevel error -y -ss 1 -i "$file" -frames:v 1 -vf 'scale=1200:-2' -f mjpeg "$cache" </dev/null && [[ -s $cache ]] && exit 6 ;;
    application/pdf) pdftoppm -f 1 -l 1 -singlefile -scale-to-x 1200 -scale-to-y -1 -jpeg -- "$file" "${cache%.jpg}" && exit 6 ;;
  esac
fi 2>/dev/null

# Documents, media and archives
case $mime in
  application/pdf) pdftotext -l 10 -nopgbrk -q -- "$file" - && exit 5 ;;
  audio/*|video/*|image/*) mediainfo "$file" && exit 5 ;;
  text/html) w3m -dump -cols "$width" "$file" && exit 5 ;;
esac 2>/dev/null
case $ext in
  tar|tgz|tbz2|txz|tzst|gz|bz2|xz|zst|zip|7z|rar|iso|deb|jar) bsdtar --list --file "$file" && exit 5 ;;
  json) jq --color-output . "$file" && exit 5 ;;
esac 2>/dev/null

# Text, in the colours of the terminal. Debian names the bat command batcat.
if [[ $(file --dereference --brief --mime-encoding -- "$file") != binary ]]; then
  bat=bat
  has bat || bat=batcat
  "$bat" --color=always --style=plain --theme=ansi --line-range=:500 -- "$file" 2>/dev/null && exit 5
  head -n 500 -- "$file" && exit 5
fi

file --dereference --brief -- "$file"
exit 5
