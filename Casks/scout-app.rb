cask "scout-app" do
  version "0.1.0"
  sha256 "42e7e3cd0e0f2e9533b04505a6766863cf9137631494ec18bdcd842cda6e954c"

  url "https://github.com/adrianliechti/scout/releases/download/v0.1.0/scout-app_0.1.0_macOS_arm64.zip"
  name "Scout"
  desc "Tabbed browser powered by Scout"
  homepage "https://github.com/adrianliechti/scout"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Scout.app"

  uninstall quit: "com.adrianliechti.scout"
end
