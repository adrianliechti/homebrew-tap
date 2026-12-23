cask "scout-app" do
  version "0.2.0"
  sha256 "c0222549f0b683204c970d0a3bf560bd6f09cd3b17206cbaa447b83ce8365978"

  url "https://github.com/adrianliechti/scout/releases/download/v0.2.0/scout-app_0.2.0_macOS_arm64.zip"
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
