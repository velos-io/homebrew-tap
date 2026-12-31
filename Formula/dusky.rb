# typed: false
# frozen_string_literal: true

class Dusky < Formula
  desc "Autonomous agent orchestrator in Rust"
  homepage "https://github.com/velos-io/dusky"
  version "0.3.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "9b9ab48c595839211d45b849beb2307e41c7cce40ee8fe25a55addfc01c77f00"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c4aefae4744eef4492d133808260804e4008790b376196859db54fd805c3fff6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a1d20acfc64e01453ff6f0e673518bce3dcf5dcd33fcd5968d618381d644e92"
    else
      url "https://github.com/velos-io/dusky/releases/download/v#{version}/dusky-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef7a8840d1583574f6ddd39b11846884ea63cb5eecdc83b944c6595db55ae042"
    end
  end

  def install
    bin.install "dusky"
  end

  test do
    assert_match "dusky", shell_output("#{bin}/dusky --version")
  end
end
