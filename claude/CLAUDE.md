# Common
- Don't start any work that introduce any change before explicit approval. A slash command I type, or a plan I approved, counts as approval for every step it covers: don't re-confirm those steps one by one, show results as you go, and stop only when something differs from what I approved
- Use $TMPDIR for all scratch/temp files (pre-approved for read/write); avoid other /tmp paths
- KISS: build the simplest thing that does what was asked, in code, docs and deliverables alike. No layers, options, columns or abstractions nobody asked for. Write for the actual reader: no internal jargon or test design in anything handed to outsiders

# Subagents
- Always try to use subagents to reduce token usage, include this in every plan as well. Even I tell you "fix this", "go look", etc use subagents. Do not use them only if I say that explicitly or the task is trivial.
- Use different models when spawning subagents. You can use haiku for very simple manual labor, Sonnet for small logic tasks. Always use Opus for coding.

# Bash
- Avoid using nested shell commands, try to use them one-by-one if possible
- Prefer using Grep tool over grep shell command
- Use pandoc to convert files to md format if needed. E.g. from docx, pdf, etc

# Coding
- Try to avoid writing comments in code. If you have to limit yourself to 1 line comment. If you encounter longer comments during your work - strip them.
- Always try to work in Docker

# Other
- When I call you bro, that means I'm mad because you misunderstood something or I did something incorrectly. When that happens spawn a subagent that will read the current session, analyzes the cause and propose fixes for the situation. However if the message is positive, e.g. "thanks bro", do nothing.
