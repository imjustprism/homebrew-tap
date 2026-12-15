class Borer < Formula
  desc "Blazing fast, Rust-based reverse engineering tool built for humans and AI"
  homepage "https://github.com/imjustprism/borer"
  version "0.3.4"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.4/borer-v0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "fb474bf55d16cc5aa765f11f035d8042b94ba97b0abd30f35a0bf105c59333d4"
    end
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.4/borer-v0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "3d60aa90d60262ce479b92c9c29053069945a63bb945028e65c282b2744f49d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imjustprism/borer/releases/download/v0.3.4/borer-v0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "633d0fd2685eeedc978537196e07a97ade4fc21a309c5658d5322ae05bb307c8"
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
