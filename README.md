# pr-char

Prompt character for ZSH that is green after a successful command and red after a failed one. Root gets `#` (always red). Alternative to [pr-user](https://github.com/zpm-zsh/pr-user).

### Example

```sh
PROMPT='... $pr_char '
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_CHAR_SYMBOL` | `❯` | Prompt character for a regular user |
| `PR_CHAR_ROOT_SYMBOL` | `#` | Prompt character for root |

Glyphs: `❯` is U+276F (a standard Unicode dingbat, not a Nerd Font glyph).

## Prerequisites

Depends on [zsh-colors](https://github.com/zpm-zsh/colors). With [zpm](https://github.com/zpm-zsh/zpm) it is loaded automatically.

## Installation

Add `zpm load zpm-zsh/pr-char` into your `.zshrc`.
