---
name: parley
description: Speak your next message instead of typing it. Hands off to the local `parley` voice-to-text pipeline, then uses the spoken transcript as your next message. Use when the user invokes `/parley` or asks to dictate / talk their next message.
---

# parley

## What this skill does

Bridges Claude Code to the local `parley` voice-to-text pipeline until Claude
Code supports an interactive TTY (tracking: anthropics/claude-code#26353 and
\#9881).

When invoked, pause and hand off to the user's terminal, then use their pasted
transcript as the next message.

## When to use

When the user invokes `/parley` — they want to speak their next message instead
of typing it.

## v1 workflow (current — no TTY support yet)

Tell the user exactly this, then stop and wait:

> Open a separate terminal and run `parley`.
> Press any key to start → speak → press any key to stop → edit in your editor → save & quit.
> Paste the output here and I'll use it as your next message.

Do not generate any other response until the user pastes the transcript back.

## v2 upgrade path (when Claude Code adds PTY/interactive Bash)

Replace the hand-off prompt above with a direct Bash tool call:

```
parley
```

The skill body becomes a one-liner. The slash-command habit and install
pattern are already in place.

## Installation

The shell pipeline and this skill install together — see the project README:
https://github.com/BlueFenixProductions/parley

```bash
# clone + install (binary, lib, and this skill)
git clone https://github.com/BlueFenixProductions/parley.git
cd parley && ./install.sh
```

After that, `/parley` is available in any Claude Code session on the machine.

### Prerequisites

- `pw-record` (PipeWire), an editor, and `curl` (for server mode)
- whisper.cpp: either `whisper-cli` + a model locally, or a running
  whisper-server reachable at `PARLEY_SERVER`
