export PATH="$HOME/.local/bin:$PATH"
# Kitty mengirim TERM=xterm-kitty; kalau terminfo-nya tidak ada di server,
# perintah seperti clear gagal. Turunkan ke xterm-256color sebagai cadangan.
if ! infocmp "$TERM" >/dev/null 2>&1; then
  export TERM=xterm-256color
fi
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
alias ll='ls -lah --color=auto'
alias ls='ls --color=auto'
