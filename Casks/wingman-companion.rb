cask "wingman-companion" do
  version "0.2.2"
  sha256 "c4227277ea48a9807d43c308d76dc6b699967c3289ab8f4caa13209447ff16cd"

  url "https://github.com/adrianliechti/wingman-companion/releases/download/v#{version}/wingman-companion_#{version}_macOS_arm64.zip"
  name "Wingman"
  desc "Run local models and connect cloud providers through one API"
  homepage "https://github.com/adrianliechti/wingman-companion"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Wingman.app"

  # Only remove quarantine from the installed app after verifying the pinned signer.
  postflight_steps do
    run "/usr/bin/codesign",
        args: ["--verify", "--strict", '-R=identifier "com.adrianliechti.wingman" and certificate leaf = H"FE51AA315EAE929C7190968F9E8DB5C9AE5C37D3"', "{{appdir}}/Wingman.app"]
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
