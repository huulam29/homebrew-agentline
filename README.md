# Homebrew tap for Agentline

[Agentline](https://github.com/huulam29/AgentLine) runs AI pipelines with approval steps.

```bash
brew install --cask huulam29/agentline/agentline
```

Needs a Mac with Apple silicon and macOS 15 (Sequoia) or later. The app isn't signed by Apple
yet: the first time you open it, choose **Done**, then **System Settings > Privacy & Security >
Open Anyway**. You do this once.

Update with `brew upgrade --cask agentline`. `brew uninstall --cask agentline` removes the app
and keeps your data; `brew uninstall --zap --cask agentline` also deletes your pipelines,
settings and keys in `~/Library/Application Support/agentline`.

The cask is updated for each release by `scripts/update_cask.sh` in the Agentline repository.
