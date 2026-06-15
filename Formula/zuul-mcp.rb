# typed: false
# frozen_string_literal: true

class ZuulMcp < Formula
  desc "MCP server for interacting with Zuul CI"
  homepage "https://github.com/clappingmonkey/zuul-mcp"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.13.0/zuul-mcp-darwin-arm64"
      sha256 "57e49079d922a92ce99ee285ff857a6878462ed417836c20f1acd6d6d8913464"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.13.0/zuul-mcp-darwin-amd64"
      sha256 "ff6ca2093c4dd7cba4290701e35517cf32d0e3e2131416fe0161cb039e702084"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.13.0/zuul-mcp-linux-arm64"
      sha256 "48054374349ead6ca21c1e45c120bf98a0e83b7f9b8694ac30f69dec70f8786e"
    end
    on_intel do
      url "https://github.com/clappingmonkey/zuul-mcp/releases/download/v0.13.0/zuul-mcp-linux-amd64"
      sha256 "05842d8098459eef3ee21b4274644200feacb73877ee32c7f088bddec1ccaeac"
    end
  end

  def install
    bin.install Dir["zuul-mcp-*"].first => "zuul-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuul-mcp --version")
  end
end
