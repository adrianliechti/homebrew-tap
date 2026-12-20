cask "scout-app" do
  version "0.1.5"
  sha256 "293a491c8a6d7630a31a5a8ed10fd8681dec41798b7af4a07943d371fd878b3e"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.5/scout-app_0.1.5_macOS_arm64.zip"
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
