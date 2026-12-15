cask "claude-studio@beta" do
  version "2.6.0-beta.1"
  sha256 "0a70f86024320a3f613b1a9242858852ab3e000248317a24fe6e3877769efa6b"

  url "https://github.com/MT-SUPER-POWER/agy-claude-studio/releases/download/v#{version}/Claude-Studio-v#{version}-macOS-Universal.dmg"
  name "Claude Studio Installer (Beta)"
  desc "Native UI aesthetics and productivity plugin installer for Google Antigravity"
  homepage "https://github.com/MT-SUPER-POWER/agy-claude-studio"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  conflicts_with cask: "claude-studio"

  app "Claude Studio Installer.app"

  caveats <<~EOS
    Claude Studio Installer is ad-hoc signed (not notarized with a paid Apple Developer ID).
    If macOS Gatekeeper blocks the first launch:
      1. Click "Done" on the warning dialog, open System Settings -> Privacy & Security, and click "Open Anyway", OR
      2. Run: xattr -dr com.apple.quarantine "/Applications/Claude Studio Installer.app"
  EOS
end
