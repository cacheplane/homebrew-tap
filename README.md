# Cacheplane Homebrew tap

Agent Workspace requires an Apple silicon Mac running macOS Tahoe 26 or later.

```sh
brew tap cacheplane/tap
brew trust --cask cacheplane/tap/agent-workspace
brew install --cask cacheplane/tap/agent-workspace
```

The trust command applies only to this cask. Skip that line on older Homebrew versions without `brew trust`.

Open Agent Workspace from Applications. The cask also links the bundled CLI. Run `agent-workspace --version` to check it.

Find the [Mac releases](https://github.com/cacheplane/b4app/releases) and [source](https://github.com/cacheplane/b4app) on GitHub.
