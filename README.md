# Homebrew Tap for Claude Studio (`agy-claude-studio`)

Install the native macOS 1-Click GUI Installer (`Claude Studio Installer.app`):

```bash
brew install --cask mt-super-power/tap/claude-studio
```

If macOS Gatekeeper blocks the first launch:
- Click **Done** -> open **System Settings -> Privacy & Security** -> **Open Anyway**, or run:
  ```bash
  xattr -dr com.apple.quarantine "/Applications/Claude Studio Installer.app"
  ```

Upgrade:

```bash
brew upgrade --cask claude-studio
```

Uninstall installer app:

```bash
brew uninstall --cask claude-studio
```
