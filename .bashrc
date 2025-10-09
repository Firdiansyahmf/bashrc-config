# =========================================================
# === HyprMac Style ~/.bashrc by Programf (Version 1.3) ====
# =========================================================

# --- Basic Color ---
BLACK='\033[0;30m'
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
MAGENTA='\033[1;35m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
RESET='\033[0m'

# --- Futuristic Header (UTF-8 Safe) ---
cyber_header() {
# echo -e ""
  echo -e "${BLUE}╔═══════════════════════════════════════════════════╗"
  echo -e "${CYAN}║${GREEN}   ⦿ ⊚ ⦾ ◉  ${BLUE} ${BLUE}HyprMac ${WHITE}bash style loaded!${CYAN} ◉ ⦾ ⊚ ⦿ ${CYAN}  ║${RESET}"
  echo -e "${BLUE}╚═══════════════════════════════════════════════════╝"
  echo -e "${CYAN}⟢${BLUE}───────────────────${MAGENTA}⦿∘◉${GREEN}─────────────────────────────${WHITE}⟣"
  echo -e "${BLUE}⚙ ${WHITE}.𖥔 ݁˖Enjoy prompt, ${MAGENTA}programf. ${WHITE}── .✦"
  echo -e ""
}

# --- Git branch ---
parse_git_branch() {
  git branch 2>/dev/null | grep '*' | sed 's/* //'
}

# --- Path (shortened) ---
short_pwd() {
  echo "${PWD/#$HOME/~}"
}

# --- Prompt (Cyber Style) ---
PS1="\[\e[1;36m\]┌─[\[\e[1;35m\]\u\[\e[1;37m\]@\[\e[1;36m\]\h\[\e[1;33m\] \$(short_pwd)\[\e[1;32m\] → \$(parse_git_branch)\[\e[1;36m\]]\n\[\e[1;36m\]└─\$ \[\e[0m\]"

# --- Aliases ---
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias cls='clear; source ~/.bashrc'
alias edit='nano ~/.bashrc'
alias py='python3'
alias fetch='clear && cyber_header'

# --- Enable Colorful Commands ---
export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad
export LS_COLORS=$LS_COLORS:'di=1;34:ln=1;36:so=35:pi=33:ex=1;32:bd=1;33:cd=1;33:su=37;41:sg=30;43:tw=30;42:ow=34;42'

# --- On Start ---
clear
cyber_header

# --- Make comment a path with "#" if you don't use Spicitify App ---
export PATH=$PATH:/home/programf/.spicetify

# --- History Config ---
HISTCONTROL=ignoredups:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

# --- Input & Locale Fix ---
if [ -z "$INPUTRC" ]; then
  export INPUTRC=/etc/inputrc
fi

export LC_ALL=C.UTF-8
export LANG=C.UTF-8
