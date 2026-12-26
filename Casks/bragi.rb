cask "bragi" do
  version "0.2.3"
  sha256 "0242569b9ad93f84e16d665b9e4ef67f90878253756e89a27461ab2af4393d4b"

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
