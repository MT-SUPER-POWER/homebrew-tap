cask "claude-studio" do
  version "2.5.2-beta.2"
  sha256 "a867315bfc949edf90a3bb3909ed19b6e1da1b6d85b881f5e6f7be93de98f0af"

  url "https://github.com/MT-SUPER-POWER/agy-claude-studio/releases/download/v#{version}/Claude-Studio-v#{version}-macOS-Universal.dmg"
  name "Claude Studio Installer"
  desc "Native UI aesthetics and productivity plugin installer for Google Antigravity"
  homepage "https://github.com/MT-SUPER-POWER/agy-claude-studio"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Claude Studio Installer.app"

  caveats <<~EOS
    Claude Studio Installer is ad-hoc signed (not notarized with a paid Apple Developer ID).
    If macOS Gatekeeper blocks the first launch:
      1. Click "Done" on the warning dialog, open System Settings -> Privacy & Security, and click "Open Anyway", OR
      2. Run: xattr -dr com.apple.quarantine "/Applications/Claude Studio Installer.app"
  EOS
end
