# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.18.2"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.18.2/wolkie-darwin-arm64.tar.gz"
      sha256 "18328390c29946e6cadbcadbb14efbb97d781502cf20d35d978bce95c812a370"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.2/wolkie-darwin-amd64.tar.gz"
      sha256 "26020e73bcdb5d2c23aff0f65a3e980b33d15e1f9cfe8aff083337ebf26704e8"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.18.2/wolkie-linux-arm64.tar.gz"
      sha256 "99aab3868847dab8828b34b1fbc48c6dda370759cd88f1e8e17fde9fdfb73035"
    end

    on_intel do
      url "https://wolkie.app/releases/0.18.2/wolkie-linux-amd64.tar.gz"
      sha256 "ca4992f08ebfaf4757ef9603a685972264750e24e61067fa273fa27298ae5258"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
