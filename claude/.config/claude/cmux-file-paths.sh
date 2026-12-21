#!/usr/bin/env bash
# SessionStart hook: stdout is added to the session's context.
# Hook reference: https://code.claude.com/docs/en/hooks
set -euo pipefail

if [[ -n "${CMUX_CLAUDE_WRAPPER_SHIM:-}" ]]; then
    cat <<'MSG'
Running inside cmux. When you mention a file path the user may want to open, put it in a fenced code block with no language tag, one path per line, and refer to it in prose without repeating it. Do not write such paths as inline code or markdown links: Claude Code turns those into its own links, which open its internal viewer and break Cmd+click in cmux.
MSG
fi
