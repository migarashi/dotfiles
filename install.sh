#!/bin/sh -eu

brew bundle

osascript -e 'set volume alert volume 0'
[ -f "pn.mp3" ] || sox -n pn.mp3 synth 16:00:00 pinknoise
cp .vimrc .zshrc ~
code_dir="$HOME/Library/Application Support/Code/User"
mkdir -p "$code_dir"
cp settings.json "$code_dir/"
defaults write com.apple.screencapture location ~/Downloads/
touch ~/Downloads/wr.md ~/Downloads/n.md
git config --global core.quotepath false
git config --global user.email "${1:-103835638+migarashi@users.noreply.github.com}"
git config --global user.name "${2:-migarashi}"

echo done!
