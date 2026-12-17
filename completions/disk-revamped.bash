# shellcheck shell=bash

_disk_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_disk_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  case "${prev}" in
  --theme)
    _disk_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}" || :
    return
    ;;
  status)
    _disk_revamped_reply -W "percentage icon fg_color bg_color used total read write all free inodes purgeable graph fill_rate full_eta mounts" -- "${cur}" || :
    return
    ;;
  --render)
    _disk_revamped_reply -W "jobs options" -- "${cur}" || :
    return
    ;;
  --notify)
    _disk_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --icons)
    _disk_revamped_reply -W "ascii nerd" -- "${cur}" || :
    return
    ;;
  --fixed-width)
    _disk_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --popup-key | --eat-key | --mount | --mounts | --medium | --compact | --interval | --detail-interval | --history-length | --medium-thresh | --high-thresh | --low-icon | --medium-icon | --high-icon | --low-fg-color | --medium-fg-color | --high-fg-color | --low-bg-color | --medium-bg-color | --high-bg-color | --percentage-format | --size-format | --inodes-format | --separator | --percentage-label | --used-label | --total-label | --free-label | --read-label | --write-label | --inodes-label | --purgeable-label | --graph-label | --fill-rate-label | --full-eta-label | --mounts-label | --all-label | --percentage-width | --used-width | --total-width | --free-width | --read-width | --write-width | --inodes-width | --purgeable-width | --graph-width | --fill-rate-width | --full-eta-width | --mounts-width | --all-width | --eat-path | --eat-count | --eat-interval)
    return
    ;;
  *) ;;
  esac

  _disk_revamped_reply -W "apply list status refresh card scan popup eat daemon doctor version help --json --theme --popup-key --eat-key --mount --mounts --interval --detail-interval --render --medium --compact --history-length --notify --medium-thresh --high-thresh --low-icon --medium-icon --high-icon --low-fg-color --medium-fg-color --high-fg-color --low-bg-color --medium-bg-color --high-bg-color --percentage-format --size-format --inodes-format --separator --icons --fixed-width --percentage-label --used-label --total-label --free-label --read-label --write-label --inodes-label --purgeable-label --graph-label --fill-rate-label --full-eta-label --mounts-label --all-label --percentage-width --used-width --total-width --free-width --read-width --write-width --inodes-width --purgeable-width --graph-width --fill-rate-width --full-eta-width --mounts-width --all-width --eat-path --eat-count --eat-interval" -- "${cur}" || :
}

complete -F _disk_revamped disk-revamped
