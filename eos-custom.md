Install

homebrew
mcfly (hb)

deltaclient

btrf assistant
snapper 

mpv 
mpv-mpris

I'm not sure how I managed to get the snapper tab to appear in btrfs assistant. Maybe by installing snapper-tools, snapper-support (despite failed install), or starting snappper services ... IDK

alias pkgdep="pacman -Qq | fzf --preview 'pactree -lur {} | sort' --layout reverse --bind 'enter:execute(pactree -lu {} | sort | less)'"

tlp
