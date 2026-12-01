# --- Oh My Zsh -------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# --- PATH helpers ----------------------------------------------------------
path_prepend() { [ -d "$1" ] && export PATH="$1:$PATH"; }
path_append()  { [ -d "$1" ] && export PATH="$PATH:$1"; }

path_prepend "$HOME/.local/bin"

# --- Toolchains (each one is skipped if not installed) ---------------------
# bun
export BUN_INSTALL="$HOME/.bun"
path_prepend "$BUN_INSTALL/bin"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# Java
[ -d /Library/Java/JavaVirtualMachines/zulu-17.jdk ] &&
  export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home

# Android SDK
export ANDROID_HOME="$HOME/Library/Android/sdk"
path_append "$ANDROID_HOME/emulator"
path_append "$ANDROID_HOME/platform-tools"

# opencode
path_prepend "$HOME/.opencode/bin"

# grok
if [ -d "$HOME/.grok" ]; then
  path_prepend "$HOME/.grok/bin"
  fpath=("$HOME/.grok/completions/zsh" $fpath)
  autoload -Uz compinit && compinit -C
fi

# --- Machine-local overrides & secrets (not in git) ------------------------
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
