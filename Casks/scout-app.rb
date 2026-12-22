cask "scout-app" do
  version "0.1.11"
  sha256 "47a6409c0fa1a033e7ab437dfea89b396726246cf75ad29f74c3114ca4bdf3a4"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.11/scout-app_0.1.11_macOS_arm64.zip"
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
