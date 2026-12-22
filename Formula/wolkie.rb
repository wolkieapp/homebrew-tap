# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.13.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.13.0/wolkie-darwin-arm64.tar.gz"
      sha256 "43143d53a061cb1f90c4bdd9d385889a449379f562e1e08766f30afb18566654"
    end

    on_intel do
      url "https://wolkie.app/releases/0.13.0/wolkie-darwin-amd64.tar.gz"
      sha256 "014506bfd750d3c9f74b92269b065198154df836796d0bbf99f76af10c3b7127"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.13.0/wolkie-linux-arm64.tar.gz"
      sha256 "7a8a02f6a8fdf2cf24904205d9f1611aa5586d9650268f4d959a0d6697a727b4"
    end

    on_intel do
      url "https://wolkie.app/releases/0.13.0/wolkie-linux-amd64.tar.gz"
      sha256 "205a04cbb92863c466fb806772ba35989e57491c4252f7dd568a969cdb384921"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
