#!/bin/sh
set -eu

herdr=${HERDR_BIN_PATH:-herdr}
if [ ! -x "$herdr" ]; then
  herdr=$(command -v herdr)
fi

current_pane() {
  HERDR_PANE_ID= "$herdr" pane current | jq -er '.result.pane.pane_id'
}

move_pane() {
  layout=$("$herdr" pane layout --pane "$pane")
  # As in tmux, navigation at a zoomed pane's edge leaves focus in place.
  [ "$(printf '%s\n' "$layout" | jq -r '.result.layout.zoomed')" = false ] ||
    return 0
  [ "$(current_pane)" = "$pane" ] || return 0
  exec "$herdr" pane focus --pane "$pane" --direction "$direction"
}

case "${1:-}" in
  workspace)
    case "${2:-}" in [0-9]) ;; *) exit 2 ;; esac
    workspaces=$("$herdr" workspace list)
    workspace=$(printf '%s\n' "$workspaces" |
      jq -r --argjson index "$2" '.result.workspaces[$index].workspace_id // empty')
    [ -n "$workspace" ] || exit 0
    exec "$herdr" workspace focus "$workspace"
    ;;
  move|edge)
    direction=${2:-}
    case "$direction" in
      left) key=f9 ;;
      down) key=f10 ;;
      up) key=f11 ;;
      right) key=f12 ;;
      *) exit 2 ;;
    esac
    if [ "$1" = move ]; then
      pane=${HERDR_ACTIVE_PANE_ID:?}
      info=$("$herdr" pane process-info --pane "$pane")
      if printf '%s\n' "$info" | jq -e '
        (.result.process_info.foreground_processes // [])
        | length == 1 and
          (.[0].name | ascii_downcase | test("^(vim|view|vimdiff)$"))
      ' >/dev/null; then
        [ "$(current_pane)" = "$pane" ] || exit 0
        exec "$herdr" pane send-keys "$pane" "$key"
      fi
    else
      pane=${3:?}
    fi
    move_pane
    ;;
  *) exit 2 ;;
esac
