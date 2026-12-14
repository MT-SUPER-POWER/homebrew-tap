# Homebrew Tap for Claude Studio (`agy-claude-studio`)

Install the native macOS 1-Click GUI Installer (`Claude Studio Installer.app`):

- **Stable**:
  ```bash
  brew install --cask mt-super-power/tap/claude-studio
  ```
- **Beta channel** (tracks pre-releases with automatic `brew upgrade`):
  ```bash
  brew install --cask mt-super-power/tap/claude-studio@beta
  ```

If macOS Gatekeeper blocks the first launch:
- Click **Done** -> open **System Settings -> Privacy & Security** -> **Open Anyway**, or run:
  ```bash
  xattr -dr com.apple.quarantine "/Applications/Claude Studio Installer.app"
  ```

Check installed version & upgrade:

```bash
brew list --cask --versions
brew upgrade --cask claude-studio       # stable
brew upgrade --cask claude-studio@beta  # beta channel
```

Switch between `claude-studio` and `claude-studio@beta`:

```bash
brew uninstall --cask claude-studio && brew install --cask mt-super-power/tap/claude-studio@beta
```

Uninstall installer app:

```bash
brew uninstall --cask claude-studio@beta # or claude-studio
```
