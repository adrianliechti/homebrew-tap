cask "scout-app" do
  version "0.1.1"
  sha256 "d1c9d09d11f6bb6d55ca49c82e7318a962fb9c0cc0cc3f46ea7332c3fafd223e"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.1/scout-app_0.1.1_macOS_arm64.zip"
  name "Scout"
  desc "Tabbed browser powered by Scout"
  homepage "https://github.com/adrianliechti/scout"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Scout.app"

  # Scout is not notarized. Limit the quarantine exception to this bundle.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Scout.app"]
  end

  uninstall quit: "com.adrianliechti.scout"
end
