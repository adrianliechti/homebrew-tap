cask "scout-app" do
  version "0.1.10"
  sha256 "b18c1240d9649c786a1f8ed345ae96c858f7181153be71baab29127e335a7a6a"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.10/scout-app_0.1.10_macOS_arm64.zip"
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
