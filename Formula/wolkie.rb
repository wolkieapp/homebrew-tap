# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.10.0/wolkie-darwin-arm64.tar.gz"
      sha256 "9b39eb3e23117ec56506a2dde726e9df2d6069ed6e29d91101933f2ce5b1f2f0"
    end

    on_intel do
      url "https://wolkie.app/releases/0.10.0/wolkie-darwin-amd64.tar.gz"
      sha256 "a3d51920a71324b70ea1cc90b78ea3cd0a5b97e484fd041b3ec29a743e1702d6"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.10.0/wolkie-linux-arm64.tar.gz"
      sha256 "3ce6cc0c152d4680700837528788d5cb2160d082db9e31f62d33b9e0262a4886"
    end

    on_intel do
      url "https://wolkie.app/releases/0.10.0/wolkie-linux-amd64.tar.gz"
      sha256 "2649bff084688f696e159a3f080f22ab0f76fa1f4ae75df1d68c2a9cbec998f6"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
