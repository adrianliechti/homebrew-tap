cask "scout-app" do
  version "0.2.2"
  sha256 "015bfccc37d7dd102a9595495befa0009665730892bf8db48365d189d950581a"

  url "https://github.com/adrianliechti/scout/releases/download/v0.2.2/scout-app_0.2.2_macOS_arm64.zip"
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
