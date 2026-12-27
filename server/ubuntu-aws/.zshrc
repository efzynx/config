export PATH="$HOME/.local/bin:$PATH"
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
alias ll='ls -lah --color=auto'
alias ls='ls --color=auto'
