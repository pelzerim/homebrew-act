# Homebrew tap for Agentic Crafting Table

Installs [Agentic Crafting Table](https://github.com/pelzerim/agentic-crafting-table) on a Mac with Apple silicon.

```sh
brew install --cask pelzerim/act/agentic-crafting-table
```

Upgrade, after quitting the app:

```sh
brew upgrade --cask agentic-crafting-table
```

The build is ad-hoc signed and not notarized. The cask removes the quarantine flag after installing, so macOS opens the app.
Uninstalling leaves your workspace data in `~/Library/Application Support/agent-crafting-table`.

What the app needs besides itself (Git, the GitHub CLI, an agent CLI) is listed in
[its setup guide](https://github.com/pelzerim/agentic-crafting-table/blob/main/docs/setup.md).
