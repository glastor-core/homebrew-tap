# Homebrew Formula for glastor-core/homebrew-tap
class Zerho < Formula
  desc "Zero-Node, 100% Safe Rust frontend dev server and production bundler"
  homepage "https://zerho.xyz"
  version "1.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/glastor-core/jester/releases/download/v#{version}/zerho-macos-arm64.tar.gz"
      sha256 "797f119cd74431a2231dbc577ba4304f15091e2858d595a8dd9251901e389464"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/glastor-core/jester/releases/download/v#{version}/zerho-linux-x86_64.tar.gz"
      sha256 "7f6ad49f40e0ddcffc1c558dc420164f6aa566dfaecbff396f3c202e9d7dcac6"
    end
  end

  def install
    bin.install "zerho"
  end

  test do
    assert_match "zerho #{version}", shell_output("#{bin}/zerho --version")
  end
end
