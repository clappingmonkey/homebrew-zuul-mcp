# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.3/zuul-mcp-darwin-arm64"
      sha256 "cf6c1a796ec00900c55049a82cefef8671876ee8c8f6ccd700a7ebac31622cf1"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.3/zuul-mcp-darwin-amd64"
      sha256 "11e739b395b2f209186650945c4a0b2ead50bfa6e8b542bc530dd02df1fa87ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.3/zuul-mcp-linux-arm64"
      sha256 "cdb8c60ef905482ea1f0f269d0f74622a9377c55f9cd9cefb23fb838f0e92d4e"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v1.0.3/zuul-mcp-linux-amd64"
      sha256 "53bdb9b01ca288b7e80841cc69c1dd2a28a18445ed32b38a3e3283ddf297e56e"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
