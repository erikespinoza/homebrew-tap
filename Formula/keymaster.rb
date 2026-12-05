# commit: 6bde31ad92481b4cc2479133d8ad1338c2a3bbe2
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.12.04"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.04/keymaster-2026.12.04-darwin-arm64.tar.gz"
      sha256 "2296ef477ec06cf672269f2099cc54357e7a5c93aa01aee3d0584c890a1e773e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.04/keymaster-2026.12.04-linux-amd64.tar.gz"
      sha256 "d379a46170d6fd1fbbc2741d178908a9cda98a90b5c129f2bed39ad4131b0943"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
