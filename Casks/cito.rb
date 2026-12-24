# Release template. Generate the installable Cask with packaging/release.py.
cask "cito" do
  version "0.34.0"
  sha256 "86077ba44232f79bb64a18148036b32a681bb7b873c0ce79f03a7fb6c2e657ff"

  url "https://github.com/Tefx/cito/releases/download/v#{version}/Cito-macos-arm64.dmg"
  name "Cito"
  desc "Cross-harness agent and human signaling network"
  homepage "https://cito.tefx.one/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  # Homebrew owns the installed app and both command links, including custom appdir installs.
  app "Cito.app"
  binary "#{appdir}/Cito.app/Contents/MacOS/Cito", target: "cito"
  binary "#{appdir}/Cito.app/Contents/MacOS/Cito", target: "cito-mcp"

  uninstall launchctl: "com.tefx.cito.daemon",
            quit:      [
              "one.tefx.cito",
              "one.tefx.cito.ui",
            ],
            delete:    "~/Library/LaunchAgents/com.tefx.cito.daemon.plist"

  zap trash: "~/.cito"
end
