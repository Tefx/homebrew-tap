# Release template. Generate the installable Cask with packaging/release.py.
cask "cito" do
  version "0.25.0"
  sha256 "dfe639cfb26604a2a776349d54e9bc66a3a1be4f36af8f606979d2f7bd51b771"

  url "https://github.com/Tefx/cito/releases/download/v#{version}/Cito-macos-arm64.zip"
  name "Cito"
  desc "Cross-harness agent and human signaling network"
  homepage "https://tefx.github.io/cito/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cito.app"
  binary "#{appdir}/Cito.app/Contents/MacOS/Cito", target: "cito"
  binary "#{appdir}/Cito.app/Contents/MacOS/Cito", target: "cito-mcp"

  uninstall launchctl: "com.tefx.cito.daemon",
            quit:      ["one.tefx.cito", "one.tefx.cito.ui"],
            delete:    "~/Library/LaunchAgents/com.tefx.cito.daemon.plist"

  zap trash: "~/.cito"
end
