#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

massmusic() {
  yt-dlp -x --audio-format mp3 \
    -o "/home/ultimateLoser/Music/%(title)s.%(ext)s" "$1"
}


alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
fetch

tomas() {
  local src="$HOME/Music"
  local dst="$HOME/Games/ddlc-win/DDLC-1.1.1-pc/custom_bgm"
  mkdir -p "$dst"
  if [ $# -eq 0 ]; then
    cp -v "$src"/*.mp3 "$dst"/
  else
    for q in "$@"; do
      find "$src" -maxdepth 1 -iname "*$q*.mp3" -exec cp -v {} "$dst"/ \;
    done
  fi
}

export PATH=$PATH:/home/ultimateLoser/.spicetify
