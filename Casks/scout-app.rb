cask "scout-app" do
  version "0.1.12"
  sha256 "1db1039c179fe34a695e3b8cab218557d429a623ad9a6ebb65b255a2ba8ae8c3"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.12/scout-app_0.1.12_macOS_arm64.zip"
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
