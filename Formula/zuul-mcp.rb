# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.1/zuul-mcp-darwin-arm64"
      sha256 "6d155ea5f8c4cdbf936f4f34a4d2331ae6dc6750208151096ece93935ac61b17"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.1/zuul-mcp-darwin-amd64"
      sha256 "30b1f3533c11307cd6a7770d970952dafe878c6471fe98080fb61fdcff0f18c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.1/zuul-mcp-linux-arm64"
      sha256 "0faf5a40320dde7bd4bb6e9f7144c3a04df0c0aed1dfc6c6aea80ec882ec55c7"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.1/zuul-mcp-linux-amd64"
      sha256 "da8a15903e78a91f2840dc5cc7cd01cde67d7cbaafad1c5007b5f8da36153804"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
