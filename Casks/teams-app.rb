cask "teams-app" do
  version "0.0.1"
  sha256 "cbeb538b2568f83bc5d05194d11244fb50d917df8070f98c107a492a4f2f4af6"

  url "https://github.com/adrianliechti/teams/releases/download/v0.0.1/teams-app_0.0.1_macOS_arm64.zip"
  name "Teams Launcher"
  desc "Dedicated WebKit window for Microsoft Teams with session recovery"
  homepage "https://github.com/adrianliechti/teams"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Teams.app"

  # Clear quarantine only after verifying the installed app against the pinned certificate.
  postflight_steps do
    run "/usr/bin/codesign",
        args: ["--verify", "--strict", '-R=identifier "com.adrianliechti.teams" and certificate leaf = H"7C00AE5707024C94E502FD180D839F5BE09AC582"', "{{appdir}}/Teams.app"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Teams.app"]
  end

  uninstall quit: "com.adrianliechti.teams"
end
