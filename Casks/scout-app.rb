cask "scout-app" do
  version "0.3.6"
  sha256 "38537771ee260f50df3a80a2d307e0560a7201e8466768904df2ef7cf80d8154"

  url "https://github.com/adrianliechti/scout/releases/download/v0.3.6/scout-app_0.3.6_macOS_arm64.zip"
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
