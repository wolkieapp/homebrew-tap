# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.11.0/wolkie-darwin-arm64.tar.gz"
      sha256 "c6157b0efd3bec67a54173c61f1d34a39cdc3914433762791cceefb0cf144dcc"
    end

    on_intel do
      url "https://wolkie.app/releases/0.11.0/wolkie-darwin-amd64.tar.gz"
      sha256 "12b3771f117b45beb18fe1cd354925f4de9c6e8fa0d1a4d52b5f047627e6c4f3"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.11.0/wolkie-linux-arm64.tar.gz"
      sha256 "12a2acad71f54eabbb54a8bc538b67c2c32ec443407d0058fd6fda1679364629"
    end

    on_intel do
      url "https://wolkie.app/releases/0.11.0/wolkie-linux-amd64.tar.gz"
      sha256 "f98902dc10a4a9fbb538b988938d6ece96122e5efa152c3474c4173b7ff02fa0"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
