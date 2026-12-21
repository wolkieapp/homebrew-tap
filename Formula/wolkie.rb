# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.12.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.12.0/wolkie-darwin-arm64.tar.gz"
      sha256 "763dbf55b8d6f21e7422235d7df3d814e9b63cb15008a99ac3d7e2404cf3ca1f"
    end

    on_intel do
      url "https://wolkie.app/releases/0.12.0/wolkie-darwin-amd64.tar.gz"
      sha256 "4a4402ca93fee4b3a8ff1d068f66a67f91c2762f035bd4db882f4f302beccb74"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.12.0/wolkie-linux-arm64.tar.gz"
      sha256 "997b024545aaa363eeb5495be43eace0aea85fb1948d9df79efe610356a115b5"
    end

    on_intel do
      url "https://wolkie.app/releases/0.12.0/wolkie-linux-amd64.tar.gz"
      sha256 "14362766a61ae015dc19d30b095235f25fe111926548b3fcf999e538574be745"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
