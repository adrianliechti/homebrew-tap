cask "scout-app" do
  version "0.3.0"
  sha256 "759bf8caaa66e2175bb2a7b2ad0f4614cacab63aa657b04493efb777b041cbad"

  url "https://github.com/adrianliechti/scout/releases/download/v0.3.0/scout-app_0.3.0_macOS_arm64.zip"
  name "Scout"
  desc "Tabbed browser powered by Scout"
  homepage "https://github.com/adrianliechti/scout"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Scout.app"

  # Check the installed app before clearing its quarantine flag.
  postflight_steps do
    run "/usr/bin/codesign",
        args: ["--verify", "--strict", '-R=identifier "com.adrianliechti.scout" and certificate leaf = H"AF1EB63E39E531B8FAA2C61536C8D9D5C5426878"', "{{appdir}}/Scout.app"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Scout.app"]
  end

  uninstall quit: "com.adrianliechti.scout"
end
