# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.18.1"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.18.1/wolkie-darwin-arm64.tar.gz"
      sha256 "6d26559a56255359551d4525bfcf45a85c1ab009681e1bf5c550e9ce9fc7c720"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.1/wolkie-darwin-amd64.tar.gz"
      sha256 "588f558a0305288eb8b95a1caaf594d6e2d35cec87956f375561e85ee8188861"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.18.1/wolkie-linux-arm64.tar.gz"
      sha256 "0ff7a076e0f9c7b5dc8c6bf746d564ffe4132aeacded55e6af956e60b0a78cc1"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.1/wolkie-linux-amd64.tar.gz"
      sha256 "e26a33059967cc546cab4645d6c26e4cfbd420a9754863b55713204b32a79976"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
