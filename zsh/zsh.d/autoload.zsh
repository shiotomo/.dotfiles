autoload -Uz compinit compaudit
typeset -gU fpath

_zshrc_init_completion() {
  emulate -L zsh
  setopt extendedglob
  local cache=${XDG_CACHE_HOME:-$HOME/.cache}/zsh
  cache=${cache:a}
  local dump=$cache/compdump-${OSTYPE}-${MACHTYPE}-${ZSH_VERSION}
  local -a inputs
  local input stamp content temporary directory status_code
  local -i changed=0
  local -A info

  if [[ ! -d $cache ]] && ! (umask 077; command mkdir -p "$cache"); then
    compinit -D
    return
  fi
  if ! zmodload -F zsh/stat b:zstat ||
      [[ -L $cache || ! -O $cache ]] ||
      ! zstat -H info -- "$cache" || (( info[mode] & 8#77 )); then
    compinit -D
    return
  fi

  # 上位ディレクトリに書き込める他の利用者は、キャッシュディレクトリを置き換えられる。
  directory=${cache:A:h}
  while [[ $directory != / ]]; do
    if ! zstat -H info -- "$directory" ||
        (( (info[uid] != EUID && info[uid] != 0) ||
           ((info[mode] & 8#22) && !(info[mode] & 8#1000)) )); then
      compinit -D
      return
    fi
    directory=${directory:h}
  done
  dump=${cache:A}/${dump:t}
  if [[ -L $dump || ( -e $dump && ! -f $dump ) || -e $dump.zwc || -L $dump.zwc ]]; then
    compinit -D
    return
  fi

  # パスの順序と更新時刻を確認する。シンボリックリンク先も対象にする。
  inputs=( "${fpath[@]}" ${^fpath}/^([^_]*|*~)(N) ${^fpath}.zwc(N) )
  stamp="# zshrc completion v1 ${(qqqq)${fpath[@]:a}} | ${(qqqq)inputs}"
  if [[ -z ${ZSHRC_REBUILD_COMPLETION-} && -f $dump && -O $dump ]] &&
      zstat -H info -- "$dump" && (( !(info[mode] & 8#77) )); then
    content=$(<"$dump")
    if [[ $content == '#files: '* && ${content##*$'\n'} == "$stamp" ]]; then
      for input in "${inputs[@]}"; do
        if [[ ! $dump -nt $input && -e $input ]]; then
          changed=1
          break
        fi
      done
      if (( ! changed )); then
        # 保存済みのキャッシュを使う前に補完パスを監査する。監査に失敗した場合は、
        # キャッシュを読まず、compinitに安全でないパスの処理を任せる。
        if compaudit >/dev/null 2>&1; then
          compinit -C -d "$dump"
        else
          compinit -D
        fi
        return
      fi
    fi
  fi

  # 非公開の一時ディレクトリでキャッシュを生成し、完成後に置き換える。
  temporary=$(command mktemp -d "$cache/.compdump.XXXXXXXX") || {
    compinit -D
    return
  }
  : > "$temporary/before"
  compinit -d "$temporary/dump"
  status_code=$?
  if (( status_code == 0 )); then
    if [[ -s $temporary/dump ]] && printf '%s\n' "$stamp" >> "$temporary/dump"; then
      command chmod 600 "$temporary/dump" &&
        command touch -r "$temporary/before" "$temporary/dump" &&
        command mv -f "$temporary/dump" "$dump"
    fi
    _comp_dumpfile=$dump
  fi
  command rm -f "$temporary/dump" "$temporary/before"
  command rmdir "$temporary"
  return $status_code
}

if _zshrc_init_completion && (( ${+functions[compdef]} )); then
  (( ${+functions[zicdreplay]} )) && zicdreplay
  (( ${+functions[_zinit]} )) && compdef _zinit zinit
fi
unfunction _zshrc_init_completion
