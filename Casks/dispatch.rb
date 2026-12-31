cask "dispatch" do
  version "1.0.36"
  sha256 "92c2adce725d9704c9067b14d53ae731ef410e6477b0b3e5c86ef28f3895fcfd"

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
