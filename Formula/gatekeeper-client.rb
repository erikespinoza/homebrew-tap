# commit: d87b34e0a705b12699f85cc424c74f03eac5899c4056f425c5fdf12f76b4e04f
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "2026.12.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.25/gatekeeper-client-2026.12.25-darwin-arm64.tar.gz"
      sha256 "d3ebc77ae7053b534a3c02887af869f04a6f3ed9dec48496a06225421580ea6c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.25/gatekeeper-client-2026.12.25-linux-amd64.tar.gz"
      sha256 "9146a56fc5f20a25cfeee0dd07053366e62ac152d54259504be18820ed5b1854"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
