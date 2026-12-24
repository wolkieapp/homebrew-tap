# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.15.0/wolkie-darwin-arm64.tar.gz"
      sha256 "95f8197e5d373975c7060387e9ec6df856d3e47b796dbb2b5d155dc25f7d2e7d"
    end

    on_intel do
      url "https://wolkie.app/releases/0.15.0/wolkie-darwin-amd64.tar.gz"
      sha256 "060bfbf4d7db7a23628e3707f48870d311f72d973b14f118c05434bfa671a676"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.15.0/wolkie-linux-arm64.tar.gz"
      sha256 "8f872e4523c7cabc93a0377bbe8899b5bf14e0dc8dee1714251a216278c82004"
    end

    on_intel do
      url "https://wolkie.app/releases/0.15.0/wolkie-linux-amd64.tar.gz"
      sha256 "88508652714d8e3e5f8a7e230606c55b54b9cb6b8df0373cdde48d56a62cd7ac"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
