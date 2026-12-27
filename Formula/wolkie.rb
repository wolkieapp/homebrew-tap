# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.17.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.17.0/wolkie-darwin-arm64.tar.gz"
      sha256 "78a2e53c649f19cd6786f8887278bb7f0e10c1ecb76f8c60227940a3f8923042"
    end

    on_intel do
      url "https://wolkie.app/releases/0.17.0/wolkie-darwin-amd64.tar.gz"
      sha256 "f72a0aaf46444e8e0c13a9451d3f51c8d59ede62d53f0c1bc28e85898868b28b"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.17.0/wolkie-linux-arm64.tar.gz"
      sha256 "7994dea96f6f0e8b732309f0fc0be367c86ab5d5b70828cd09d09bb7fcdd5431"
    end

    on_intel do
      url "https://wolkie.app/releases/0.17.0/wolkie-linux-amd64.tar.gz"
      sha256 "8646c02f7548a3cc9c3b662b8f0a03e965728198d6ed2661b23536cf6ed8d6a9"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
