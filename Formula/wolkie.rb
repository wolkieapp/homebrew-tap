# typed: false
# frozen_string_literal: true

class Wolkie < Formula
  desc "CLI for the Wolkie cloud platform"
  homepage "https://wolkie.app"
  version "0.19.0"

  on_macos do
    on_arm do
      url "https://wolkie.app/releases/0.19.0/wolkie-darwin-arm64.tar.gz"
      sha256 "3977f59cf75421820b1781e6a36059290677ada8b104fbba79898611d9b4bc4d"
    end

    on_intel do
      url "https://wolkie.app/releases/0.19.0/wolkie-darwin-amd64.tar.gz"
      sha256 "b56bd205f0c83d84671fef81e364366ef0fd4e73bd592879966c0cbe31c37544"
    end
  end

  on_linux do
    on_arm do
      url "https://wolkie.app/releases/0.19.0/wolkie-linux-arm64.tar.gz"
      sha256 "96a6937e27284be5b9fc9c810c13a812a1bedfd3823315bd541321633fc1f095"
    end

    on_intel do
      url "https://wolkie.app/releases/0.19.0/wolkie-linux-amd64.tar.gz"
      sha256 "6e92e28d04733a09d0185ce10f5058c7225e9cae0b747267beb1320a1320ddd1"
    end
  end

  def install
    bin.install "wolkie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wolkie --version")
  end
end
