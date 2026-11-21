# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.0/zuul-mcp-darwin-arm64"
      sha256 "af4a2814acbbfd486af378d0dfe353bfa5898c8f4226b05e3a9695463091076a"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.0/zuul-mcp-darwin-amd64"
      sha256 "b3f554756d84cba7aac04981c734aec1fb4c182349b792389bef44b2aa90d8ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.0/zuul-mcp-linux-arm64"
      sha256 "b25d1a2dff5b9319303dc957bff119b5ae5bb36281d8e71219d1fea523a87a68"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.0/zuul-mcp-linux-amd64"
      sha256 "3127b4e596f1f7d4f1dfa0d5825670c7ad0373ba7e0a1150adb1fc1c38975946"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
