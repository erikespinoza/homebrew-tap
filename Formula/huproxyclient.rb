# commit: afd48f23282f83e973704b451800e961a2dbcb71
class Huproxyclient < Formula
  desc "Client for huproxy, an HTTPS and WebSocket-based proxy"
  homepage "https://github.com/ThomasHabets/huproxy"
  version "2026.10.02"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.10.02/huproxyclient-2026.10.02-darwin-arm64.tar.gz"
      sha256 "f747635a05a0e663be04720c8e730128195c6725564d4a6511e1c7c350e7b70b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.10.02/huproxyclient-2026.10.02-linux-amd64.tar.gz"
      sha256 "6321ab1ab1b7e09c55b796c7e1800420489c245e5d1b3ed6f28ec90b17600dc9"
    end
  end

  def install
    bin.install "huproxyclient"
  end

  test do
    system "#{bin}/huproxyclient", "-h"
  end
end
