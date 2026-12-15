### Zinitのインストーラーが追加した設定
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

[[ -n ${ZSHRC_PROFILE-} ]] && _zshrc_profile_zinit_start=$EPOCHREALTIME
source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
if [[ -n ${ZSHRC_PROFILE-} ]]; then
  _zshrc_profile_report "Zinit core" "$_zshrc_profile_zinit_start"
  unset _zshrc_profile_zinit_start
fi
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# 必要なZinit拡張をTurboモードなしで読み込む
# (拡張の読み込みに必要な設定)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

zinit ice lucid; zinit light "zsh-users/zsh-syntax-highlighting"
zinit light "zsh-users/zsh-autosuggestions"
zinit light "momo-lab/zsh-abbrev-alias"

### Zinitのインストーラーが追加した設定はここまで

