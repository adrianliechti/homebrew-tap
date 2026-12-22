cask "wingman-companion" do
  version "0.1.0"
  sha256 "064b7a60a518b68afe37287ade83a84a0ff5c9700c2f2233d3cb065c030a7618"

  url "https://github.com/adrianliechti/wingman-desktop/releases/download/v#{version}/wingman-companion_#{version}_macOS_arm64.zip"
  name "Wingman"
  desc "Run local models and connect cloud providers through one API"
  homepage "https://github.com/adrianliechti/wingman-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wingman.app"

  uninstall quit: "com.adrianliechti.wingman"

  zap trash: [
    "~/Library/Caches/com.adrianliechti.wingman",
    "~/Library/HTTPStorages/com.adrianliechti.wingman",
    "~/Library/Saved Application State/com.adrianliechti.wingman.savedState",
    "~/Library/WebKit/com.adrianliechti.wingman",
  ]
end
