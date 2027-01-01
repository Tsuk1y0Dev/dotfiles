## Environment
export ANDROID_HOME="$HOME/Development/Android/sdk"
export PATH="$HOME/Development/Android/flutter/bin:$HOME/.rive/bin:$HOME/.local/bin:$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools"
export SUDO_EDITOR="nvim"
export EDITOR="nvim"
export VISUAL="nvim"
export DOTNET_ROLL_FORWARD="LatestMajor"

## History and shell behavior
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

## Fast native completion
autoload -Uz compinit && compinit -C
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

## Aliases
alias .='cd ./'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias nv="nvim ."
alias kitty="kitty --single-instance"
alias scandoc='scanimage -d "pixma:04A9173B_238099"'

## Bindkeys
bindkey -s ^f "tmux-sessionizer\n"
bindkey -s '\eh' "tmux-sessionizer -s 0\n"
bindkey -s '\et' "tmux-sessionizer -s 1\n"
bindkey -s '\en' "tmux-sessionizer -s 2\n"
bindkey -s '\es' "tmux-sessionizer -s 3\n"

## Functions
clip() {
  if (( $# == 0 )); then
    print "usage: clip <command> [args...]" >&2
    return 2
  fi

  local -a ps
  "$@" 2>&1 | tee /dev/tty | wl-copy
  ps=(${pipestatus[@]})
  return $ps[1]
}

ex() {
  local archive="$1"
  local base_dir="$2"

  if [[ -z "$archive" || -z "$base_dir" ]]; then
    print "usage: ex <archive-path> <destination-base-dir>" >&2
    return 2
  fi

  if [[ ! -f "$archive" ]]; then
    print "ex: archive not found: $archive" >&2
    return 1
  fi

  mkdir -p -- "$base_dir" || return 1

  local name="${archive:t}"
  name="${name%.*}"
  [[ "$name" == *.tar ]] && name="${name%.tar}"

  local out_dir="$base_dir/$name"
  mkdir -p -- "$out_dir" || return 1

  case "$archive" in
    (*.tar.gz|*.tgz)   tar -xzf -- "$archive" -C "$out_dir" ;;
    (*.tar.bz2|*.tbz2) tar -xjf -- "$archive" -C "$out_dir" ;;
    (*.tar.xz|*.txz)   tar -xJf -- "$archive" -C "$out_dir" ;;
    (*.tar.zst)        tar --use-compress-program=unzstd -xf -- "$archive" -C "$out_dir" ;;
    (*.tar.lz4)        tar --use-compress-program=lz4 -xf -- "$archive" -C "$out_dir" ;;
    (*.tar)            tar -xf -- "$archive" -C "$out_dir" ;;
    (*.zip)            unzip -q -- "$archive" -d "$out_dir" ;;
    (*.7z)             bsdtar -xf -- "$archive" -C "$out_dir" ;;
    (*.rar)            bsdtar -xf -- "$archive" -C "$out_dir" ;;
    (*)                bsdtar -xf -- "$archive" -C "$out_dir" ;;
  esac
}

command_not_found_handler() {
  echo "Nice typo: '$1'. Enjoy the train."
  sl
  return 127
}

fav-wall() {
  local num=$1
  local desc=$2
  local tags=$3
  local dir="$HOME/Media/Wallpapers"
  local fav_file="$dir/favorites.md"

  local file
  file=$(find "$dir" -maxdepth 1 -iname "b-${num}.jpg" -printf "%f\n" -quit)

  if [[ -z "$file" ]]; then
    return 1
  fi

  local file_lower
  file_lower=$(echo "$file" | tr '[:upper:]' '[:lower:]')
  echo "| **$num** | \`$file_lower\` | ${desc:-No description} | ${tags:-#general} |" >> "$fav_file"
}

## Prompt
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_HIGHLIGHT_STYLES[command]='fg=255,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=255,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=255,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=255,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=239,italic'
ZSH_HIGHLIGHT_STYLES[path]='fg=250'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=244'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=247'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=247'
ZSH_HIGHLIGHT_STYLES[string]='fg=243,italic'
ZSH_HIGHLIGHT_STYLES[assign]='fg=245'

eval "$(starship init zsh)"
eval "$(zoxide init --cmd cd zsh)"
