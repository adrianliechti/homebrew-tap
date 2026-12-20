cask "scout-app" do
  version "0.1.6"
  sha256 "756a7daa97ec8e627bc1ef7e87cc7c89fb8ad4e80a826c0dd62494833b463f13"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.6/scout-app_0.1.6_macOS_arm64.zip"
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
