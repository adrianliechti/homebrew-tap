cask "teams-app" do
  version "0.0.2"
  sha256 "a94b6e411318a6ba18d4b4018306aeee20923f2023ae8f5f7840d61d3704aa04"

  url "https://github.com/adrianliechti/teams/releases/download/v0.0.2/teams-app_0.0.2_macOS_arm64.zip"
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
