# commit: pending-first-release
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-0.1.0/gatekeeper-client-0.1.0-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-0.1.0/gatekeeper-client-0.1.0-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
