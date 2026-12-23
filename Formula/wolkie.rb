# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.14.0/wolkie-darwin-arm64.tar.gz"
      sha256 "d4ae248fd4d6fbf99330d8223a2d768bed808dc88306c854b72b75ff6f5c163e"
    end

    on_intel do
      url "https://wolkie.app/releases/0.14.0/wolkie-darwin-amd64.tar.gz"
      sha256 "86813fcb0bb98759b4ee172f47cea1145ee92d923130f3048f58fd15949bf352"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.14.0/wolkie-linux-arm64.tar.gz"
      sha256 "5fa52c3302309339c42adce01852459b7df787ce7c71f029fc67e4f7dad11ec0"
    end

    on_intel do
      url "https://wolkie.app/releases/0.14.0/wolkie-linux-amd64.tar.gz"
      sha256 "d4822cdc37acee86fd093b6ee704d1dd4057a740b0ca3ab330872ae7b2f146e7"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
