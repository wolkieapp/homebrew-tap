# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.18.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.18.0/wolkie-darwin-arm64.tar.gz"
      sha256 "70ba20ffff6042bbe583ecb4220ea7b7f214649776315bc2ac8e7a2f807c449e"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.0/wolkie-darwin-amd64.tar.gz"
      sha256 "be342a426a41da7ffa33a8eae669b31876148f9d2de1df179f647dfa98156518"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.18.0/wolkie-linux-arm64.tar.gz"
      sha256 "ca22c0d887991012c75334c7841c7ee43f82a338be256b810c2f6e7d36f04e5b"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.0/wolkie-linux-amd64.tar.gz"
      sha256 "f7e0f15c430b0fa2b9627beb9d8a73782ddf9a73c2cc5d179e67d32dc4c95c0e"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
