# =====================================================================
# 1. POWERLEVEL10K INSTANT PROMPT (Doit impérativement rester TOUT en haut)
# =====================================================================
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# =====================================================================
# 2. VARIABLES D'ENVIRONNEMENT STATIQUES & PATH (Pas de commandes ici)
# =====================================================================
# Homebrew & Outils système
export PATH="/opt/homebrew/bin:$PATH"
export HOMEBREW_AUTO_UPDATE_SECS=86400

# Java (OpenJDK 17)
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH

# Outils de Dev (Gawk, Ghcup, Alire, GCC)
export PATH="/opt/homebrew/opt/gawk/libexec/gnubin:$PATH"
export PATH="$HOME/.ghcup/bin:$PATH"
export PATH="$HOME/alire/bin:$PATH"
export PATH="/opt/gcc-14.2.0-3-aarch64/bin:$PATH"

# Éditeur par défaut
export EDITOR="hx"
export VISUAL="hx"

# Gestion de l'historique Zsh
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt SHARE_HISTORY
setopt APPEND_HISTORY
setopt HIST_REDUCE_BLANKS

# =====================================================================
# 3. ALIASES & RACCOURCIS SYSTEME
# =====================================================================
alias ls="eza --icons=always --git"
alias ll="eza -lh --icons=always --git"
alias la="eza -lah --icons=always --git"
alias tree="eza --tree --icons=always"
alias cat="bat --style=plain"
alias preview="bat"
alias qrun='qemu-system-riscv64 -machine virt -bios none -nographic -m 128M -kernel'

# =====================================================================
# 4. CONFIGURATION DE L'AUTOCOMPLÉTION & COMPINIT
# =====================================================================
if type brew &>/dev/null; then
  fpath+=("$(brew --prefix)/share/zsh-completions")
fi

autoload -Uz compinit && compinit -u

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'

# =====================================================================
# 5. CHARGEMENTS LOURDS EXTÉRIEURS
# =====================================================================
# Configuration SDK pour macOS
export SDKROOT=$(xcrun --sdk macosx --show-sdk-path 2>/dev/null)
export LIBRARY_PATH="$SDKROOT/usr/lib"
export LDFLAGS="-L$SDKROOT/usr/lib"
export C_INCLUDE_PATH="$SDKROOT/usr/include"

# Environnements Python (Conda)
if [ -f "$HOME/miniforge3/etc/profile.d/conda.sh" ]; then
  source "$HOME/miniforge3/etc/profile.d/conda.sh"
fi

# =====================================================================
# 6. INTEGRATION DES OUTILS INTERACTIFS
# =====================================================================
# Zoxide
eval "$(zoxide init --cmd cd zsh)"

# FZF — méthode moderne, gère les keybindings proprement
eval "$(fzf --zsh)"

# Options FZF
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS="--border=rounded --margin=0,1 --layout=reverse --height=40%"
export FZF_CTRL_R_OPTS="--no-multi --bind=tab:down --bind=shift-tab:up"
# FZF-TAB — chargé après fzf pour éviter les conflits
if [ -f "/opt/homebrew/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh" ]; then
  source "/opt/homebrew/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh"
fi

zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --icons=always --color=always $realpath'
zstyle ':fzf-tab:complete:cat:*' fzf-preview 'bat --color=always --style=changes $realpath'

export FZF_CTRL_R_OPTS="--no-multi --bind=tab:down --bind=shift-tab:up"
# Ctrl+R — réassigné en dernier pour ne pas être écrasé par fzf-tab
bindkey -r "^R"
bindkey '^R' fzf-history-widget

# =====================================================================
# 7. PLUGINS DE TERMINAL & THEME (Toujours à la toute fin)
# =====================================================================
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
if [[ -z "$ZSH_AUTOSUGGEST_VERSION" ]]; then
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Added by Antigravity IDE
export PATH="/Users/dorianmarechallyet/.antigravity-ide/antigravity-ide/bin:$PATH"
