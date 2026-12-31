# typed: false
# frozen_string_literal: true

class Dusky < Formula
  desc "Autonomous agent orchestrator in Rust"
  homepage "https://github.com/velos-io/dusky"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1062d83a5c1cc6cf05d42930f2509b643fb2735a211a62b2dce4464ed8414bd6"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "eaf4826051f6abcd6b576c597347d0daa1d55b408bf60ac5005ee114d369594b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdcd7d1846c534931312cecdacb36ee3d33ed3868556e505e158ae900637adc2"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0caddbe114a34a49814a229a1f4da53332f4de4bee325c4c4086b299473d22f0"
    end
  end

  def install
    bin.install "dusky"
  end

  test do
    assert_match "dusky", shell_output("#{bin}/dusky --version")
  end
end
