cask "agent-workspace" do
  version "0.1.1"
  sha256 "39d527d16ae6e50de93eb382f9e5ee27b9c965beedf9963b3d073add8a701778"

  url "https://github.com/cacheplane/b4app/releases/download/mac-v#{version}/Agent-Workspace-#{version}.zip"
  name "Agent Workspace"
  desc "Workspace for Codex, Claude Code, and B4 agent conversations"
  homepage "https://b4.run/app/download"

  livecheck do
    url :url
    regex(/^mac-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Agent Workspace.app"
  binary "#{appdir}/Agent Workspace.app/Contents/Helpers/agent-workspace"

  uninstall launchctl: "com.cacheplane.b4app.coordinator",
            quit:      "com.cacheplane.b4app",
            delete:    "~/Library/LaunchAgents/com.cacheplane.b4app.coordinator.plist"

  zap trash: [
    "~/Library/Application Support/b4app",
    "~/Library/LaunchAgents/com.cacheplane.b4app.coordinator.plist",
  ]
end
