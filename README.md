# second-brain-foundation

A Claude Code skill that lays the foundation of a second brain for a business owner: one vault of plain markdown files on your own disk, read in Obsidian.

What it builds, in about ten minutes:

- **A vault with every room already wired.** A personal wing for your life, and a business wing in four layers: what the business is made of, what is moving right now, how things get done, and why decisions go the way they go. Every folder has its own door sign saying what belongs there.
- **A written law for where things go**, in `99_Meta/structure-doctrine.md`, and a `CLAUDE.md` at the top of the vault, so every Claude session you open there knows the house rules before it says a word.
- **A first conversation about your business.** It asks a few questions, one at a time, and writes your answers into the business wing.

Then it stops.

## Install

```bash
npx skills add -g breakthrough-edu/second-brain-foundation -a claude-code -y
```

Then open a new Claude Code session and say:

> set up my second brain

You need [Claude Code](https://claude.com/claude-code). [Obsidian](https://obsidian.md) is where you read the vault; the setup offers to install it.

## Updating

```bash
npx skills update -g second-brain-foundation
```

An update changes the skill, never a vault it already laid.

## License

MIT
