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
      sha256 "0725679be255a8ea455571a2aa8d509a0064e1edf5e23eb6f9605af12251e62c"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b4401fab4fbfe4580360932a462f978c8f871a2c11ddce8d479c052aaf1b8873"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bb1cf153edc8fc0182d4a146982f2a1b28aaf1b900de420e84d9f856be7c2e0"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9dd7ad1973d97e3faaa5e49a4765b4b8b929967901b441f336bde1dd1e9fc5a"
    end
  end

  def install
    bin.install "dusky"
  end

  test do
    assert_match "dusky", shell_output("#{bin}/dusky --version")
  end
end
