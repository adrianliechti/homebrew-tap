cask "scout-app" do
  version "0.1.7"
  sha256 "2841fcae372ff28e0f6d4fecff4730803ef66251a490b136a383ad1e6639040d"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.7/scout-app_0.1.7_macOS_arm64.zip"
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
