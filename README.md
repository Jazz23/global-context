# global-context

Claude Code plugin that injects `context.md` into every session (startup, resume, clear, compact) through a `SessionStart` hook using `hookSpecificOutput.additionalContext`.

## Edit
Put your context in `context.md`. Write facts ("The user's VPS runs Ubuntu 24.04"), not system-style commands. Keep it under 10,000 characters.

## Sync to every machine
1. Upload `global-context.zip` as a plugin in your claude.ai account and turn it on.
2. On each machine, Claude Code v2.1.273+ with `syncClaudeAiPlugins` enabled.
3. On a VPS, sign in with `claude auth login` (not `CLAUDE_CODE_OAUTH_TOKEN`, `ANTHROPIC_AUTH_TOKEN`, or `apiKeyHelper`, which skip plugin sync).

## Test locally
    claude --plugin-dir ./global-context
