# Homebrew tap for Buddy

[Buddy](https://github.com/JinyangWang27/buddy) shows you which of your Claude Code and Codex sessions is waiting for you. It happens to be a pet, and lives in a pane of your terminal on macOS or Linux.

```sh
brew install JinyangWang27/buddy/buddy
```

It installs Buddy 0.2.0 or later. Other ways to install are in [Buddy's README](https://github.com/JinyangWang27/buddy#install).

The formula installs the archive of your platform from Buddy's GitHub release and checks its SHA-256 sum. It is written by a script in Buddy's repository after each release.

On Linux, run `buddy connect` again after each `brew upgrade buddy`, because the entries it writes for your agents name the folder of one version.
