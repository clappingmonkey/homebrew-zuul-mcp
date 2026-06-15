# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.0/zuul-mcp-darwin-arm64"
      sha256 "68ccc09e0ffdebd0adbcc484ee15415a56e48505752caa2e38810735de2be88b"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.0/zuul-mcp-darwin-amd64"
      sha256 "1a974bd6629d30828a13d0f44612553a982bf6588289f4db7d23c82c354e12c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.0/zuul-mcp-linux-arm64"
      sha256 "4e7c03f7a2ff6d87644f05e71ef92b957625ad53e949e0e8141a97e05ceb1193"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.14.0/zuul-mcp-linux-amd64"
      sha256 "866b4c24a655cf817d415b3126f95df65e27ff08d483c888f4200d22aad026a2"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
