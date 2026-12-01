# commit: 281f690907fca12025b362948dbaaffe27209b87
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.11.29"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.11.29/keymaster-2026.11.29-darwin-arm64.tar.gz"
      sha256 "8507a0d0d19c02fb673b3f24dc2d5b090340a35d49edb01b4866751fb78d9cb3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.11.29/keymaster-2026.11.29-linux-amd64.tar.gz"
      sha256 "6e1aa5ab7e19fbdd09bae93f0610c3ff35685a0c9961dfc2e8af53946580fe50"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
