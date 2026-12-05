# commit: 6bde31ad92481b4cc2479133d8ad1338c2a3bbe2
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.12.04"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.04/keymaster-2026.12.04-darwin-arm64.tar.gz"
      sha256 "8e2866d93ce8eec5f8d1d224aae36203bb97444821a0c746c884dcb0667492c5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.04/keymaster-2026.12.04-linux-amd64.tar.gz"
      sha256 "0f241df6b8cf80ffd3f357c77afa600030e463b9abbadbd027fdaa685e4fcb5d"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
