# commit: 004f3ea52e28fe56e5c61d4cc74a302d4b9361a475217f9bf91b10224feaac16
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "2026.12.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.25/gatekeeper-client-2026.12.25-darwin-arm64.tar.gz"
      sha256 "1c93f8635fd606ef92df425386643005db3711a10624573da957b7599b78ff49"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.25/gatekeeper-client-2026.12.25-linux-amd64.tar.gz"
      sha256 "dc6fff8a7be92c8329b75562b53fc524af0378621518400ba2b4b6c6b150e16a"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
