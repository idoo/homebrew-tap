class AppStoreConnectMcp < Formula
  desc "MCP server to ship iOS and macOS apps through App Store Connect"
  homepage "https://github.com/idoo/app-store-connect-mcp"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/idoo/app-store-connect-mcp/releases/download/v0.30.0/app-store-connect-mcp_0.30.0_darwin_arm64.tar.gz"
      sha256 "3bd9bc88aaeca369879f96b40ee075a2ccaf427876b157658e7268749ab7da2e"
    end
    on_intel do
      url "https://github.com/idoo/app-store-connect-mcp/releases/download/v0.30.0/app-store-connect-mcp_0.30.0_darwin_amd64.tar.gz"
      sha256 "b06a33703bb8c37b559001fa561bcc87756e4b5cac69832e8c22c84a33ea8d10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/idoo/app-store-connect-mcp/releases/download/v0.30.0/app-store-connect-mcp_0.30.0_linux_arm64.tar.gz"
      sha256 "390bc8b36541a1c6138b521bf84767f13c3bc13dc2438a734c4bccc073d00f92"
    end
    on_intel do
      url "https://github.com/idoo/app-store-connect-mcp/releases/download/v0.30.0/app-store-connect-mcp_0.30.0_linux_amd64.tar.gz"
      sha256 "212f74e12073fc8df56c7b8fc431d777bec3e6f1c60f6b015a9a8d5d2b190847"
    end
  end

  def install
    bin.install "app-store-connect-mcp"
  end

  def caveats
    <<~TEXT
      app-store-connect-mcp needs an App Store Connect API key:
        App Store Connect > Users and Access > Integrations > App Store Connect API
      Then register it and connect your client:
        app-store-connect-mcp auth import
        app-store-connect-mcp config install <client>   # claude-code, claude-desktop, codex, cursor, vscode, windsurf
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/app-store-connect-mcp version")
  end
end
