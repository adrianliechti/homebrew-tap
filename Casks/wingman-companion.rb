cask "wingman-companion" do
  version "0.1.0"
  sha256 "064b7a60a518b68afe37287ade83a84a0ff5c9700c2f2233d3cb065c030a7618"

  url "https://github.com/adrianliechti/wingman-companion/releases/download/v#{version}/wingman-companion_#{version}_macOS_arm64.zip"
  name "Wingman"
  desc "Run local models and connect cloud providers through one API"
  homepage "https://github.com/adrianliechti/wingman-companion"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wingman.app"

  # Only remove quarantine from the installed app after verifying the pinned signer.
  postflight_steps do
    run "/usr/bin/codesign",
        args: ["--verify", "--strict", '-R=identifier "com.adrianliechti.wingman" and certificate leaf = H"A546D2AC6D1AEE55E7E61DD15A4C265663C967E2"', "{{appdir}}/Wingman.app"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wingman.app"]
  end

  uninstall quit: "com.adrianliechti.wingman"

  zap trash: [
    "~/Library/Caches/com.adrianliechti.wingman",
    "~/Library/HTTPStorages/com.adrianliechti.wingman",
    "~/Library/Saved Application State/com.adrianliechti.wingman.savedState",
    "~/Library/WebKit/com.adrianliechti.wingman",
  ]
end
