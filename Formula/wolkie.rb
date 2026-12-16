# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.6.0/wolkie-darwin-arm64.tar.gz"
      sha256 "9f993b719c3442b4567a60e251c688479c5e476a87377855516f9da68a1b8d9c"
    end

    on_intel do
      url "https://wolkie.app/releases/0.6.0/wolkie-darwin-amd64.tar.gz"
      sha256 "67b6214cbf994a6c6ba8b51b4ebce294e6bf5554fe876f7e33283c158d9b8947"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.6.0/wolkie-linux-arm64.tar.gz"
      sha256 "9f98073a0a901274a3d8dcfe748ed216da312fcaf22217669ec5dff96e49dcaf"
    end

    on_intel do
      url "https://wolkie.app/releases/0.6.0/wolkie-linux-amd64.tar.gz"
      sha256 "b6037b07fd4b5614d766a5fc0cb56d239dca3bd5031d3d0f52ba94dd4751dbee"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
