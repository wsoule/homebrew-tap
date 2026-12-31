cask "dispatch" do
  version "1.0.37"
  sha256 "f494d08917cee6afdade469b78fcd342fb1a0899cbef1a03663416591ca6c009"

  url "https://github.com/Riffle-Works/dispatch-app/releases/download/app-v#{version}/Dispatch_#{version}_universal.dmg"
  name "Dispatch"
  desc "Task queue and tracker for coding agents, with an Overseer you talk to"
  homepage "https://dispatch.foo/"

  livecheck do
    url "https://github.com/Riffle-Works/dispatch-app/releases"
    regex(/^app-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dispatch.app"
  binary "#{appdir}/Dispatch.app/Contents/MacOS/dispatch-core"

  zap trash: [
    "~/Library/Application Support/foo.dispatch.Dispatch",
    "~/Library/Caches/foo.dispatch.Dispatch",
    "~/Library/HTTPStorages/foo.dispatch.Dispatch",
    "~/Library/Preferences/foo.dispatch.Dispatch.plist",
    "~/Library/Saved Application State/foo.dispatch.Dispatch.savedState",
    "~/Library/WebKit/foo.dispatch.Dispatch",
  ]
end
