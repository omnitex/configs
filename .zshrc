fpath+=("$HOME/.zfunc")

# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("$HOME/.zsh/completions" $fpath)
autoload -Uz compinit
compinit
# OPENSPEC:END

zstyle ':completion:*' menu select
setopt correct

if command -v gpgconf >/dev/null 2>&1; then
  export GPG_TTY=$(tty)
  gpgconf --launch gpg-agent
fi

export PATH="$HOME/.local/bin:$PATH"

# General aliases
alias ll="ls -lah"
alias ..="cd .."
alias lscu="ls /dev/cu.*"

# Git aliases
alias gst="git status"
alias gl="git log"
alias glgl="git log --oneline --graph --decorate --all"
alias gau="git add -u ."
alias gsh="git show"
alias griom="git rebase -i origin/master"
alias grioms="git rebase -i --autosquash origin/master"
alias grioma="git rebase -i origin/main"
alias griomas="git rebase -i --autosquash origin/main"
alias gcmm="git commit -m"
alias gfix="git commit --fixup"
alias gpf="git push --force-with-lease"
alias gsmu="git submodule update --init --force --recursive"
alias gcpc="git cherry-pick"
alias gbl="git branch --list"
alias gfom="git fetch origin master"
alias gfoma="git fetch origin main"
alias gfo="git fetch origin"
alias gco="git checkout"
alias gdel="git branch -D"
alias precommall="pre-commit run --all-files"

# Helper functions
svg2png() {
  local width="${2:-1024}"
  sips -s format png --resampleWidth "$width" "$1" -o "${1%.svg}.png"
}

grev() {
  local br="${1:-$(git branch --show-current)}"
  if [[ -z "$br" ]]; then
    echo "usage: grev <branch>" >&2
    return 1
  fi
  git fetch origin "$br" && git checkout -B "$br" "origin/$br"
}

_gbase() {
  git rev-parse --verify -q origin/main >/dev/null && echo main || echo master
}

grb() {
  local b=$(_gbase)
  git fetch origin "$b" && git rebase -i "origin/$b"
}

grbs() {
  local b=$(_gbase)
  git fetch origin "$b" && git rebase -i --autosquash "origin/$b"
}

gmr() {
  git diff "origin/$(_gbase)...HEAD" "$@"
}

gmrl() {
  git log --oneline "origin/$(_gbase)..HEAD"
}

precomm() {
  pre-commit run --from-ref "origin/$(_gbase)" --to-ref HEAD --show-diff-on-failure "$@"
}

# Local / machine-specific overrides
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
