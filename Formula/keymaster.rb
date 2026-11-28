# commit: 01b05b528f9c0241f23ee4129e152ab5f9ebfb06
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.11.28"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.11.28/keymaster-2026.11.28-darwin-arm64.tar.gz"
      sha256 "7bef8bbf237b6573e01f0a0d02d4c7c8f25d8f778641314b2f699d913b82d7d6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.11.28/keymaster-2026.11.28-linux-amd64.tar.gz"
      sha256 "16003cbf524beca0c4d9b52abf14824ee427bb41d99ca6a9bc0ddca53756b936"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
