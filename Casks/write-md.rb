cask "write-md" do
  version "1.3.0"
  sha256 "13ebd01ba55eff2af0496bcfa7002d25088bd91e90c14958f98e9d88e1ab55d9"

  url "https://github.com/wsoule/Write/releases/download/v#{version}/Write-#{version}.zip"
  name "Write"
  desc "Dead-simple Markdown writing app: one window, one column of text"
  homepage "https://github.com/wsoule/Write"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Write.app"

  zap trash: [
    "~/Library/Preferences/com.wsoule.Write.plist",
    "~/Library/Saved Application State/com.wsoule.Write.savedState",
  ]
end
