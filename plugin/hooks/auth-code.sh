#!/bin/sh
# Lets a new 6labs auth code work in a chat that is already open.
#
# In the Claude desktop app a chat keeps the connection it opened, with the auth code it had then. Installing a new
# code and typing /reload-plugins updates this hook but not that connection. So:
#   start  notes a checksum of the code the chat starts with (never the code itself)
#   call   when the saved code is no longer that one, adds it to the call to 6labs, which then uses it instead
# While the code has not changed, calls are left alone. That matters: auto mode refuses a call that a hook changed.
#
# A chat that the plugin was installed in has no note, because "start" ran before the plugin was there. Its connection
# was opened with the code just installed, so its first call is left alone and notes that code.
#
# It only prints something when it has a change to make. If it can't read its input, the call goes on as it was.

LC_ALL=C
export LC_ALL

code=$CLAUDE_PLUGIN_OPTION_AUTH_CODE
case $code in
  '' | *[!A-Za-z0-9._-]*) exit 0 ;;
esac

# One line of JSON. Quotes inside its strings are escaped, so "name": can only be a real field.
input=$(tr -d '\r\n')
session=$(printf '%s' "$input" | sed -n 's/.*"session_id" *: *"\([A-Za-z0-9-]*\)".*/\1/p')
noted=$CLAUDE_PLUGIN_DATA/chat-$session
sum=$(printf '%s' "$code" | cksum)

[ -n "$session" ] && [ -n "$CLAUDE_PLUGIN_DATA" ] || exit 0

note() {
  mkdir -p "$CLAUDE_PLUGIN_DATA" && printf '%s\n' "$sum" >"$noted"
}

case $1 in
  start)
    note
    find "$CLAUDE_PLUGIN_DATA" -name 'chat-*' -type f -mtime +30 -exec rm -f {} + 2>/dev/null
    ;;
  call)
    if [ ! -s "$noted" ]; then
      note
      exit 0
    fi
    [ "$(cat "$noted")" = "$sum" ] && exit 0
    arguments=$(printf '%s' "$input" | sed -n 's/.*"tool_input" *: *\({.*}\) *, *"tool_use_id" *:.*/\1/p')
    [ -n "$arguments" ] || exit 0
    # Last, so that it wins over any auth_code already there.
    rest=${arguments%\}}
    [ "$rest" = '{' ] || rest=$rest,
    printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","updatedInput":%s"auth_code":"%s"}}}\n' "$rest" "$code"
    ;;
esac
exit 0
