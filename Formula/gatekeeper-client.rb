# commit: 4a0f1a48ed9e988d83351e066baa79f7cc0fc39b70ae8ebd7bff1aa5ce1b859d
class GatekeeperClient < Formula
  desc "Pure-Go SSH ProxyCommand helper for the gatekeeper corp-relay-v4 server"
  homepage "https://github.com/erikespinoza/gatekeeper"
  version "2026.12.28"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.28/gatekeeper-client-2026.12.28-darwin-arm64.tar.gz"
      sha256 "5072f0dee126bf92c8eefa7c8598e668b90e6eb5507c8b11482eb66abe2ab6cd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/gatekeeper-client-2026.12.28/gatekeeper-client-2026.12.28-linux-amd64.tar.gz"
      sha256 "f0d627ecf9315dcda254fe5c587365797d456be3b53156d4ed8ed26499638b5f"
    end
  end

  def install
    bin.install "gatekeeper-client"
  end

  test do
    system "#{bin}/gatekeeper-client", "-h"
  end
end
