# typed: false
# frozen_string_literal: true

class Dusky < Formula
  desc "Autonomous agent orchestrator in Rust"
  homepage "https://github.com/velos-io/dusky"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bff3c9122ba2b5cb2fbe37eb2a867be99efbb1b6853ecfaff662dce75b86d52a"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ee9bc9839e457c89998f3b4425cf605098aee898a990b9ab002a3b3dd1295cd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d0d8c06dba4729361b876c5d34e3567b92bb41ce3de2d2e019f5bddee914aae"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cd07fe6dba258c84ea5b1afd602dc27a12a4d482db44157223ddcf937eab749"
    end
  end

  def install
    bin.install "dusky"
  end

  test do
    assert_match "dusky", shell_output("#{bin}/dusky --version")
  end
end
