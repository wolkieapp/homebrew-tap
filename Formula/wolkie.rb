# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.8.0/wolkie-darwin-arm64.tar.gz"
      sha256 "064882efda6f5d4e1f7500586108175c6747f4850a0b6c0bba4fede76976a499"
    end

    on_intel do
      url "https://wolkie.app/releases/0.8.0/wolkie-darwin-amd64.tar.gz"
      sha256 "c0abc9b30b9fc77d4c8d653a2de53dd1a73863830636e20a577e5f25fbae229f"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.8.0/wolkie-linux-arm64.tar.gz"
      sha256 "50b8482f49d75c555afa3d9fac834a186e89e34cc1306e08d6dc7715c752b9a6"
    end

    on_intel do
      url "https://wolkie.app/releases/0.8.0/wolkie-linux-amd64.tar.gz"
      sha256 "db28bb0c76c4a1b49692270d1bbc67a82d6ffddb09f231cf38699ea857623eae"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
