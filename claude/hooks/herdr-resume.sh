#!/usr/bin/env bash
[ -n "$OSC7577_TOKEN" ] || exit 0
exec 2>/dev/null
sid=$(jq -r '.session_id // empty')
[[ $sid =~ ^[A-Za-z0-9_-]+$ ]] || exit 0
pid=$PPID
for _ in 1 2 3 4 5 6 7 8; do
  [ "$(cat "/proc/$pid/comm")" = claude ] && break
  pid=$(awk '/^PPid:/{print $2}' "/proc/$pid/status")
  [[ $pid =~ ^[0-9]+$ ]] && [ "$pid" -gt 1 ] || exit 0
done
[ "$(cat "/proc/$pid/comm")" = claude ] || exit 0
tty=$(readlink "/proc/$pid/fd/1")
[[ $tty == /dev/pts/* ]] || exit 0
exe=$(readlink "/proc/$pid/exe")
cwd=$(readlink "/proc/$pid/cwd")
[[ $exe == /* && $cwd == /* ]] || exit 0
b64() { printf '%s' "$1" | base64 -w0; }
body="pid=$pid:time=$(date +%s):argv=$(b64 "$exe"),$(b64 --resume),$(b64 "$sid"):cwd=$(b64 "$cwd")"
mac=$(printf '%s:%s' "$body" "$OSC7577_TOKEN" | sha256sum | cut -d' ' -f1)
printf '\033]7577;%s:mac=%s\033\\' "$body" "$mac" >"$tty"
exit 0
