# Emit the updated config only when a retired command was present.
def retired: .type == "command" and .command == "~/bin/tmux-agent-attn codex";

. as $original
| ((.hooks.Stop, .hooks.PermissionRequest) | arrays) |= map(
    if any(.hooks[]?; retired) then
        .hooks |= map(select(retired | not)) | select(.hooks != [])
    else . end)
| select(. != $original)
