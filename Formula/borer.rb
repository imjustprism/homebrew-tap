class Borer < Formula
  desc "Blazing fast, Rust-based reverse engineering tool built for humans and AI"
  homepage "https://github.com/imjustprism/borer"
  version "0.3.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.2/borer-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "96dae46fdc23c88948c52a4b02fb3a4e3cfcea4ca4dcc57da86816498d917db4"
    end
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.2/borer-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "7b5358a61d14e4b07d871da2ae208636cc344d9101ce1cfea47ec5fcee365abd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.2/borer-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecd288194cdc541a5d068658dd2663fa0f019da566870109d25bff08facdcc76"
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
