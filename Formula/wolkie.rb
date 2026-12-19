# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.9.0/wolkie-darwin-arm64.tar.gz"
      sha256 "b72effe1b713fed136d2520e3953be8afbd5b190b112d3d149c89494e9883618"
    end

    on_intel do
      url "https://wolkie.app/releases/0.9.0/wolkie-darwin-amd64.tar.gz"
      sha256 "2a4047e1b5bfc17d30baf2ce91120e39b57fe186cffcfd94384afa71ec8f1157"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.9.0/wolkie-linux-arm64.tar.gz"
      sha256 "b915cea07508b1b018447ddb75e61618f82d37a7138a4c5c0ef38f563cf4c9ec"
    end

    on_intel do
      url "https://wolkie.app/releases/0.9.0/wolkie-linux-amd64.tar.gz"
      sha256 "34fcebe5448ddc225784344c2e32bc8e69f2ef42365ad58e11aa7e6d79e53f9a"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
