cask "scout-app" do
  version "0.1.8"
  sha256 "cff99c69e6441bbebd1a41258ac25af6aeaa6102c8193def176ccc4407aac076"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.8/scout-app_0.1.8_macOS_arm64.zip"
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
