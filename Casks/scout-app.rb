cask "scout-app" do
  version "0.1.2"
  sha256 "4f05e8c5464dc7cb2505bd4943db962446ef36b80f496a1a92567d9cccd46c18"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.2/scout-app_0.1.2_macOS_arm64.zip"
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
