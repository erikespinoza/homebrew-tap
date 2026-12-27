# commit: 408358a78b2d4206aeaba14e1de8a3c9d4d85b2b5d5423aea06a8b71b1e210ae
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "2026.12.27"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.27/gatekeeper-client-2026.12.27-darwin-arm64.tar.gz"
      sha256 "b1a533851bd782fad361a670bfd1b0e2a296bfe34259e61a5f7bf46b2bc4baf6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.27/gatekeeper-client-2026.12.27-linux-amd64.tar.gz"
      sha256 "dcb0de96b8111d05e044e1b4a61a9bf4f6f538edda9043eff451c3aaf12d7d88"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
