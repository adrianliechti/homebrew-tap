cask "scout-app" do
  version "0.2.1"
  sha256 "f2519d9d51c4b8615e88cf8c59a9c57339fea13a26de38c449b10d613717c8d3"

  url "https://github.com/adrianliechti/scout/releases/download/v0.2.1/scout-app_0.2.1_macOS_arm64.zip"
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
