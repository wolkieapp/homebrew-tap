# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.7.0/wolkie-darwin-arm64.tar.gz"
      sha256 "91b66b94ccee3baa2cad369972ad65a38d1187d82cc964f61568eaf7dbdf3d18"
    end

    on_intel do
      url "https://wolkie.app/releases/0.7.0/wolkie-darwin-amd64.tar.gz"
      sha256 "0eca0c342983d20bc0c8b30e9d95b10c5601700d393cab0006cca9c4b84a8879"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.7.0/wolkie-linux-arm64.tar.gz"
      sha256 "f799bcf66bc5a672ce1effd7e7e80a68828fa7a17e8c24e04ad1c3de4c100f62"
    end

    on_intel do
      url "https://wolkie.app/releases/0.7.0/wolkie-linux-amd64.tar.gz"
      sha256 "8ec0d672847c4e8d683aa6be33fe2d7d6ccc594ff5dac3eb929f84bb900461e4"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
