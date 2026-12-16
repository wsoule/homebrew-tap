cask "dispatch" do
  version "1.0.20"
  sha256 "0f02f57bd7ae14d21ca10b4dc25479390562931ba81497879f11c1d7e0514452"

  url "https://github.com/wsoule/dispatch/releases/download/app-v#{version}/Dispatch_#{version}_universal.dmg"
  name "Dispatch"
  desc "Task queue and tracker for coding agents, with an Overseer you talk to"
  homepage "https://dispatch.foo/"

  livecheck do
    url "https://github.com/wsoule/dispatch/releases"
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
