cask "bragi" do
  version "0.2.4"
  sha256 "d43c1a8bfa4c3a8929af6e7434df8cf93a00538fe3277b7676751c24f891676a"

  url "https://github.com/Fiction000/bragi/releases/download/v#{version}/Bragi-#{version}-arm64.dmg",
      verified: "github.com/Fiction000/bragi/"
  name "Bragi"
  desc "Local-first editorial CMS and decision ledger for human-agent co-writing"
  homepage "https://github.com/Fiction000/bragi"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Bragi.app"

  zap trash: [
    "~/Library/Application Support/Bragi",
    "~/Library/Preferences/dev.bragi.desktop.plist",
    "~/Library/Saved Application State/dev.bragi.desktop.savedState",
  ]
end
