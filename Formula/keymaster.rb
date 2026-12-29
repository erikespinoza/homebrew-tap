# commit: eeea7443bb110441fcd0647fca70b6f96bf7685e
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.12.27"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.27/keymaster-2026.12.27-darwin-arm64.tar.gz"
      sha256 "33f10d9307feb42506308572b33ead2ffafb754f6f29f0d8b49f603a3037aaaa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.27/keymaster-2026.12.27-linux-amd64.tar.gz"
      sha256 "9b1c2ff286ef9f4dcc9929f091f9aa173f8684bda4e6e7fba6796459a7694751"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
