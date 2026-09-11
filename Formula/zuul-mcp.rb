# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.1/zuul-mcp-darwin-arm64"
      sha256 "fae8b0944c921b1fc7586a3622bb166634f478479b58728b5e29ad478fde093d"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.1/zuul-mcp-darwin-amd64"
      sha256 "f63b220de639d08112fb1257de9dd60467aa404c28d0a0cb73cbad44dc09b68b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.1/zuul-mcp-linux-arm64"
      sha256 "334677b13d108136a17d2250751472bfd5b03b34f6990509b3f4e72ea9028b2f"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.1/zuul-mcp-linux-amd64"
      sha256 "01072486c048ad835b4400954c2457d7e9ef81c0a96040b7835f50b8fe04b104"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
