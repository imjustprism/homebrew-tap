class Borer < Formula
  desc "Blazing fast, Rust-based reverse engineering tool built for humans and AI"
  homepage "https://github.com/imjustprism/borer"
  version "0.3.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.3/borer-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "be915dd6983ffb3e059b6bf6f5d22451ecca97fa49621859a04745860a2f2715"
    end
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.3/borer-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "c0e0cc6e51ccf4032112918f29f4e185e6034c138686464de2e0689ebe6d3133"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.3/borer-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "711fb04d7ea4f49c35bfa6b710d6ccf2f75d0fd8c6d331f625c4956e9c2e82f4"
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
