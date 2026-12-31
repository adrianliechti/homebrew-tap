cask "terminal-app" do
  version "0.0.2"
  sha256 "4a0183419909991e80d620e1eee9e9b44a48632b1fd7a79ece1a6cfcc60ab0cd"

  url "https://github.com/adrianliechti/terminal/releases/download/v0.0.2/terminal-app_0.0.2_macOS_arm64.zip"
  name "Terminal"
  desc "Terminal with tabs, panes and profiles"
  homepage "https://github.com/adrianliechti/terminal"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Terminal.app"

  # Check the installed app before clearing its quarantine flag.
  postflight_steps do
    run "/usr/bin/codesign",
        args: ["--verify", "--strict", '-R=identifier "com.adrianliechti.terminal" and certificate leaf = H"AEBF520DBA63537D1AFBCAF024343509410C297B"', "{{appdir}}/Terminal.app"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Terminal.app"]
  end

  uninstall quit: "com.adrianliechti.terminal"
end
