# commit: 95b08a847ca8337fa568ccbb89f9626cccfb8aa8e12838cf41a82275f6af96f2
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "2027.01.02"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2027.01.02/gatekeeper-client-2027.01.02-darwin-arm64.tar.gz"
      sha256 "fbf063a4604a9772161e4c70695adaa2df0f7f30dfb70e5731c12dfc620d8d6d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2027.01.02/gatekeeper-client-2027.01.02-linux-amd64.tar.gz"
      sha256 "1f3edbbdd99015954398f693a9c0b80af3728baaa85e08fd9ae532e532b23cb3"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
