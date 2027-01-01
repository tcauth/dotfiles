export PATH="/home/linuxbrew/.linuxbrew/bin:$PATH"

eval "$(starship init bash)"

alias ls="eza --icons=always"

if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi
