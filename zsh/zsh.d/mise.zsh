case ${OSTYPE} in
  darwin*)
    # PATHにあるmiseを優先し、見つからなければHomebrewの配置先を確認する。
    if (( ${+commands[mise]} )); then
      eval "$(command mise activate zsh)"
    elif [[ -x /opt/homebrew/bin/mise ]]; then
      eval "$(/opt/homebrew/bin/mise activate zsh)"
    elif [[ -x /usr/local/bin/mise ]]; then
      eval "$(/usr/local/bin/mise activate zsh)"
    fi
    ;;
  linux*)
    # Linux用の設定
    eval "$(~/.local/bin/mise activate zsh)"
    ;;
esac
