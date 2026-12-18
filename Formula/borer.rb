class Borer < Formula
  desc "Blazing fast, Rust-based reverse engineering tool built for humans and AI"
  homepage "https://github.com/borer-lol/borer"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borer-lol/borer/releases/download/v0.3.6/borer-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "b7fc3d03d39c8b966c292e4fc772d0041a065a951f4b5f3eec85d642302a916d"
    end
    on_intel do
      url "https://github.com/borer-lol/borer/releases/download/v0.3.6/borer-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "2a4e408f3cb970877ffd2372708173099f48e43f953dd043d87df18084371eac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/borer-lol/borer/releases/download/v0.3.6/borer-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "906935f836c9e959bf78e5c01fd98807d44e1a1c128f443c7ff36c365b40f2b2"
    end
  end

  def install
    bin.install "borer"
    prefix.install "THIRD-PARTY-LICENSES", "RUST-STD-COPYRIGHT.html"
  end

  test do
    assert_match "borer #{version}", shell_output("#{bin}/borer --version")
  end
end
