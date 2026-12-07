# .agents

Maintained by [Fred Oliveira](https://x.com/f).

This is a set of custom skills and agent files for AI agents like Pi, Claude Code, or Codex. Many of them manage my Obsidian vault, because that's fundamental to my workflow.

## Installation

1. Clone this repository somewhere permanent. The skills are installed as symlinks, so moving or deleting the clone breaks them:

   ```sh
   git clone git@github.com:fredoliveira/agents.git ~/code/agents
   cd ~/code/agents
   ```

2. Read the install script (please, *always read install scripts*), then run it:

   ```sh
   ./install.sh                 # stable skills
   ./install.sh --experimental  # stable + experimental skills
   ```

   This symlinks each skill into `~/.claude/skills` (Claude Code) and `~/.agents/skills` (the shared folder other agents, like Codex, read from). It is safe to re-run: it refreshes its own links, removes links to skills that no longer exist in the repo, and never touches a real folder that already has the same name.

3. Restart your agent so it picks up the new skills.

To update, `git pull` - the symlinks pick up changes automatically. Re-run `./install.sh` after a pull that adds, renames or removes a skill. To remove everything, run `./install.sh --uninstall`.

### Requirements

- **Vault location:** the vault skills (`organize-inbox`, `index-atomic-notes`, `find-place-coordinates`, `weekly-review`) use paths relative to the vault, so start your agent from the vault's root folder.
- **`done`** uses Obsidian's command line tool (`obsidian`). Turn it on in Obsidian's settings and check that `obsidian vault` works in a terminal.
- **`backup-vault`** backs up `~/Documents/obsidian/umwelt` to `~/Documents/obsidian/backups` by default. Set `VAULT_DIR` and `BACKUP_DIR` to use other folders.
- **`youtube-to-atoms`** (experimental) needs Python 3 and `yt-dlp` (`python3 -m pip install yt-dlp`). It writes to `~/Documents/obsidian/yt` unless `YT_VAULT` is set.

Share your own skills if you have them!

## Obsidian skills

These are relatively specific to the inner workings of my [Obsidian](https://obsidian.md) vault, but you may find them useful too. Probably pretty quick to adapt if your vault is relatively close to [@kepano](https://x.com/kepano)'s [vault template](https://github.com/kepano/kepano-obsidian).

| Skill                    | Description                                                                              |
| ------------------------ | --------------------------------------------------------------------------------------- |
| `done`                   | Summarize an agentic session and add the summary to Obisidian                           |
| `organize-inbox`         | Move notes from `Inbox/` to appropriate folders based on their frontmatter category     |
| `index-atomic-notes`     | File atomic notes under relevant topic MOCs and discover connections to related notes   |
| `find-place-coordinates` | Add lat/lon coordinates to place notes for map visualization                            |
| `weekly-review`          | Summarize the past week's daily notes, extracting key findings, links, and action items |
| `extract-insights`       | Extract actionable lessons, key insights, emergent todos, and best practices from a note |
| `summarize-urls`         | Fetch and summarize a list of URLs into Obsidian-friendly markdown                       |
| `backup-vault`           | Create a dated zip backup of the vault, rotating old backups on a grandfather-father-son schedule |

## Experimental skills

Work-in-progress skills living in `skills-experimental/`.

| Skill              | Description                                                                              |
| ------------------ | --------------------------------------------------------------------------------------- |
| `youtube-to-atoms` | Fetch a YouTube video's transcript and extract atomic notes into an Obsidian vault      |
