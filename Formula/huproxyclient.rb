# commit: b7caad11d98acbcce67499cc85c3565885a478ec
class Huproxyclient < Formula
  desc "Client for huproxy, an HTTPS and WebSocket-based proxy"
  homepage "https://github.com/ThomasHabets/huproxy"
  version "2026.12.05"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.12.05/huproxyclient-2026.12.05-darwin-arm64.tar.gz"
      sha256 "0065a451e9cfa42bb318d6390b711c3f9a31141a10cb4fa902a53b045ad748e6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.12.05/huproxyclient-2026.12.05-linux-amd64.tar.gz"
      sha256 "c76ec20d950b97d5ba23c2173b9b23beff83ce83006b2c121c7ff158096a69ac"
    end
  end

  def install
    bin.install "huproxyclient"
  end

  test do
    system "#{bin}/huproxyclient", "-h"
  end
end
