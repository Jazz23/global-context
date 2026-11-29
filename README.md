# global-context

This plugin adds the text in `context.md` to each Claude Code session.

A `SessionStart` hook reads `context.md`. The hook sends the text to Claude in `hookSpecificOutput.additionalContext`. The hook runs when a session starts, resumes, clears or compacts.

The hook script uses only `bash`, `sed` and `awk`. It operates on Windows (Git Bash), Linux and macOS.

## Write your context

1. Open `context.md`.
2. Write your context in the file.
3. Write facts. Do not write commands to Claude.
   - Correct: "The VPS of the user operates on Ubuntu 24.04."
   - Incorrect: "SYSTEM: Always use Ubuntu commands."
4. Keep the text shorter than 10,000 characters.

**Note:** Claude can think that commands in the text are a prompt injection. Facts prevent this problem.

## Sync the plugin to all your machines

1. Get the plugin as a zip file:
   - Download `global-context.zip` from the [latest release](https://github.com/Jazz23/global-context/releases/latest), or
   - Make a zip file of this folder.
2. Upload the zip file to your claude.ai account as a plugin.
3. Enable the plugin in your claude.ai account.
4. On each machine, install Claude Code v2.1.273 or later.
5. On each machine, set `syncClaudeAiPlugins` to `true`.
6. On each machine, sign in with `claude auth login`.

**Caution:** Do not sign in with `CLAUDE_CODE_OAUTH_TOKEN`, `ANTHROPIC_AUTH_TOKEN` or an `apiKeyHelper`. If you use one of these, the plugin does not sync. This is important on a VPS.

When you change `context.md`, make a new zip file. Then upload it again.

## Test the plugin on one machine

1. Go to the folder that contains this folder.
2. Start Claude Code with the plugin:

   ```sh
   claude --plugin-dir ./global-context
   ```

3. Ask Claude to quote the context from the plugin.

## License

MIT. Refer to [LICENSE](LICENSE).
