cask "scout-app" do
  version "0.1.9"
  sha256 "85b13256a8bdf7d8db31103c887a16910832b1b0dc0abc7025d5a0538964414c"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.9/scout-app_0.1.9_macOS_arm64.zip"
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
