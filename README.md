# global-context

This plugin adds the text in `context.md` to each Claude Code session, no matter where that session lives.

## Install

- Download the latest release zip and unzip it.
- Edit context.md.
- Re-zip the folder and upload it to your claude.ai account as a plugin.
- Make sure you're logged in via `claude auth login` so plugins sync.
- Restart any `claude rc` instances.

## How it Works

A `SessionStart` hook reads `context.md`. The hook sends the text to Claude in `hookSpecificOutput.additionalContext`. The hook runs when a session starts, resumes, clears or compacts.

The hook script uses only `bash`, `sed` and `awk`. It operates on Windows (Git Bash), Linux and macOS.

## License

MIT. Refer to [LICENSE](LICENSE).
