cask "agentline" do
  version "1.0.0"
  sha256 "4bec95c7ea130af0638eec27531e332da5862803d902d0391de56667964ca61b"

  url "https://github.com/huulam29/AgentLine/releases/download/v#{version}/Agentline-#{version}-mac.zip"
  name "Agentline"
  desc "Run AI pipelines with approval steps"
  homepage "https://github.com/huulam29/AgentLine"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Agentline.app"

  zap trash: [
    "~/Library/Application Support/agentline",
    "~/Library/Caches/dev.agentline.app",
    "~/Library/HTTPStorages/dev.agentline.app",
    "~/Library/Preferences/dev.agentline.app.plist",
    "~/Library/Saved Application State/dev.agentline.app.savedState",
    "~/Library/WebKit/dev.agentline.app",
  ]

  caveats <<~EOS
    Agentline isn't signed by Apple yet. The first time you open it, macOS says it
    can't check the app: choose Done, then open System Settings > Privacy & Security
    and choose Open Anyway next to the message about Agentline. You do this once.
  EOS
end
