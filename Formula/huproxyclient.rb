# commit: c554f24a940b2188c3f85a08afaa0547b76fc612
class Huproxyclient < Formula
  desc "Client for huproxy, an HTTPS and WebSocket-based proxy"
  homepage "https://github.com/ThomasHabets/huproxy"
  version "2026.12.29"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.12.29/huproxyclient-2026.12.29-darwin-arm64.tar.gz"
      sha256 "0c2b713f70c423f673259fadc1341c4e156d279b3a03dd0668445a614da9e053"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/huproxyclient-2026.12.29/huproxyclient-2026.12.29-linux-amd64.tar.gz"
      sha256 "cdf1fda2b80ac0a0511c1674bb00c0507d965b2da34e61aa83a15aa060dffb54"
    end
  end

  def install
    bin.install "huproxyclient"
  end

  test do
    system "#{bin}/huproxyclient", "-h"
  end
end
