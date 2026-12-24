# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.16.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.16.0/wolkie-darwin-arm64.tar.gz"
      sha256 "f04de65bd6c7d0b7866d3ba3984b5f01671ab0c32de4142b4d07a7427eb5a49f"
    end

    on_intel do
      url "https://wolkie.app/releases/0.16.0/wolkie-darwin-amd64.tar.gz"
      sha256 "2176db37c84dc2548fe1dc98616e8110bd0995df787b0ab154b22511c036875f"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.16.0/wolkie-linux-arm64.tar.gz"
      sha256 "0a86e14a60105b76ddf7aafd0634ae81e22d244ba8fb5dd71ffaead52b951087"
    end

    on_intel do
      url "https://wolkie.app/releases/0.16.0/wolkie-linux-amd64.tar.gz"
      sha256 "efbfca3f2610900e35c20c0f307c2f4c3f672c14237ab925e0f8547c97e27d79"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
