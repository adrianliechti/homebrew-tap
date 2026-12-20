cask "scout-app" do
  version "0.1.4"
  sha256 "f4efb82aacf85178577610fe8e6115b5d291b9d1a242e895ae3e6e314cd8959a"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.4/scout-app_0.1.4_macOS_arm64.zip"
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
