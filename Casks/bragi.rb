cask "bragi" do
  version "0.2.5"
  sha256 "888fce4a56ed33783ea76eda059b2cfc0ac390512367e33fda6ee6ad0ad48c85"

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
