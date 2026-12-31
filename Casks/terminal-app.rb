cask "terminal-app" do
  version "0.0.3"
  sha256 "940ce797b3efb8cb81ff9822f3e292922b93777dd52297c79ecbf3964408bb54"

  url "https://github.com/adrianliechti/terminal/releases/download/v0.0.3/terminal-app_0.0.3_macOS_arm64.zip"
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
