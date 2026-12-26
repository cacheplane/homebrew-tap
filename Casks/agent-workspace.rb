cask "agent-workspace" do
  version "0.1.3"
  sha256 "e7703cda41b230d8cfdd482956a4f5aa17bd1858991c04146735e438cdf73d4b"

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
