# typed: false
# frozen_string_literal: true

class Dusky < Formula
  desc "Autonomous agent orchestrator in Rust"
  homepage "https://github.com/velos-io/dusky"
  version "0.3.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e3bfdbbdcc22496f1689b09bce5558bf0e5b56421a25ba03f92ce91d8c59048b"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "3834a240f2bf26b6a8e031600bdb2070a3e832058df98150a67f363c34ffc242"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "caacac077a1cfed4f5f9f1188c56be57b92ca09f2be16b674b4e0c1b298ec778"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42a045d5680d78ff9b2cf76a3f14b5ddb523674e5c215cecb369c250f3bab671"
    end
  end

  def install
    bin.install "dusky"
  end

  test do
    assert_match "dusky", shell_output("#{bin}/dusky --version")
  end
end
