# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.2/zuul-mcp-darwin-arm64"
      sha256 "f8c91701488606b3b7c4bac4277c1588d249932a6117e95bae5d2d6115ac0b88"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.2/zuul-mcp-darwin-amd64"
      sha256 "cebb56100b31aba0a7f99ab16d66aa1df39418c2d0804d0b2269e80e749918bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.2/zuul-mcp-linux-arm64"
      sha256 "7afdd5a170a7d5363aa17e12412692a0e88c9575b9018992a2d4a2ccf49ae684"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.2/zuul-mcp-linux-amd64"
      sha256 "6c8dbe8af7bd2457281f6001024653df313229524692d826b342e7721d446d52"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
