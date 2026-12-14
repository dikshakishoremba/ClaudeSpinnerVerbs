# Claude Spinner Verbs: Product Manager Edition

> While Claude thinks, it's *Prioritizing…*, *Aligning stakeholders…*, *Picture abhi baaki hai mere dost…* and occasionally *PIVOT! PIVOT! PIVOT!…*

A custom set of spinner verbs for [Claude Code](https://code.claude.com), built by a Product Manager who noticed a small detail and asked *why it was there*.

![Claude Code showing a PM Edition spinner verb](assets/screenshot.png)

---

## What are spinner verbs?

When Claude Code is working on your request, it shows a short, playful word next to the spinner: *Vibing…*, *Moonwalking…*, *Percolating…*, *Clauding…*. These are **spinner verbs**.

Since Claude Code v2.1.23 you can replace them, or add your own, through the `spinnerVerbs` setting in `settings.json`.

## This is how I customized and added my own spinner verbs.



## Why do they exist? (the product thinking)

A loading state is the least glamorous screen in any product. It's also one users see hundreds of times a day. Spinner verbs do a few jobs at once:

| Job | What it does for the user |
|---|---|
| **Signals it's alive** | A changing word tells you the system hasn't frozen, so you don't cancel and retry. |
| **Shrinks perceived wait** | Something to read makes the same 8 seconds feel shorter than a static "Loading…". |
| **Carries the brand voice** | Whimsical words make the tool feel human and curious instead of mechanical. |
| **Lowers anxiety** | "Moonwalking" is hard to be stressed about. |
| **Creates ownership** | Making it customizable turns a default into *your* tool, and people share what they've made their own. |

The lesson for product builders: **the moments you'd skip in a spec are often where the personality of a product lives.**

## What's inside

52 phrases across four themes:

- **Product Management:** *Prioritizing, Writing the PRD, RICE-scoring, Saying no to a feature, Checking the north star…*
- **Bollywood classics:** *Kitne aadmi the?, Mogambo khush hua, How's the josh?, Apna time aayega…*
- **Inspirational:** *Done is better than perfect, Building in public, Getting 1% better…*
- **F.R.I.E.N.D.S:** *PIVOT! PIVOT! PIVOT!, We were on a break, Could this BE any more loading?…*

See [`spinner-verbs.json`](spinner-verbs.json) for the full list.

---

## Important thing to be noted

You can only change spinner verbs in Claude Code, and it works most reliably when you run Claude Code in a terminal. The Claude app has no setting for it, whether that's the website, the mobile app, or regular chats in the desktop app.

Where your setting works and where it doesn't

1. Claude Code in a terminal: works. This is where it was designed to work. You can replace the little status words that flash while it's working ("Cerebrating…", "Percolating…") with your own list. alexandrasamuel
2. The Code tab in the desktop app: has been unreliable. Users reported that the desktop app ignores it and shows hardcoded loading text ("Thinking...", "Computing...") instead. A later report said that after the April 2026 redesign, the new thinking indicator shows generic progress text ("still thinking", "thinking more", "almost done thinking") and does not read the spinnerVerbs setting. Both reports are marked closed, but I couldn't confirm that the desktop app supports the setting now. Test it yourself before you say so publicly. claudeissues claudeissues
3. The VS Code extension: uses its own setting. It ignored the file version at one point. One user found that for Claude Code VSCode extension it works by adding it to your user settings (JSON) instead. claudeissues
4. Regular Claude chats (web, app, mobile): no option to change them.

## Installation

**Requirement:** Claude Code v2.1.23 or later (`claude --version`).

### Option 1: install script (macOS / Linux)

```bash
git clone ['https://github.com/dikshakishoremba/claude-spinner-verbs-pm-edition.git'](https://github.com/dikshakishoremba/ClaudeSpinnerVerbs.git)
cd claude-spinner-verbs-pm-edition
chmod +x install.sh
./install.sh
```

The script backs up your current settings first, then adds only the `spinnerVerbs` block. Your other settings stay as they are.

| Command | What it does |
|---|---|
| `./install.sh` | Installs for all your projects (`~/.claude/settings.json`) |
| `./install.sh --project` | Installs for the current project only (`./.claude/settings.json`) |
| `./install.sh --append` | Keeps Claude's default verbs and mixes these in |

### Option 2: manual

1. Open `~/.claude/settings.json` (create it if it doesn't exist).
2. Paste the `spinnerVerbs` block from [`spinner-verbs.json`](spinner-verbs.json) inside the top-level `{ }`. If the file already has other settings, add a comma before it.
3. Save. Your next prompt will show the new verbs.

### Option 3: just ask Claude

Open Claude Code and say:

> Add the spinnerVerbs block from this repo's spinner-verbs.json to my ~/.claude/settings.json.

### `replace` vs `append`

- `"mode": "replace"`: only your verbs show up (this repo's default).
- `"mode": "append"`: Claude's originals plus yours.

### Project settings win

If `spinnerVerbs` is set in both your user settings and a project's `.claude/settings.json`, the project one is used.

### Troubleshooting

- **Still seeing the defaults?** Check your version with `claude --version` and that `settings.json` is valid JSON (a missing comma is the usual culprit).
- **Using the VS Code extension?** The extension has had separate handling for this setting. Try the terminal first to confirm the config works.
- **Want to undo?** Restore the backup the script created (`settings.json.backup.<timestamp>`) or delete the `spinnerVerbs` block.

---

## Make your own

Fork this repo, edit the `verbs` array, and run the script. Some theme ideas: your team's inside jokes, cricket commentary, your domain's jargon (banking, healthcare, design), or your mother tongue.

If you make one, tag me. I'd love to see it.

---

**Built by Diksha Kishore** · Product Manager · Product with Diksha

*Not affiliated with Anthropic. Bollywood and F.R.I.E.N.D.S references are short, affectionate nods to the originals.*
