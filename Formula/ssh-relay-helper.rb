# commit: pending-first-release
class SshRelayHelper < Formula
  desc "SSH ProxyCommand helper for the Google SSH-over-WebSocket relay protocol"
  homepage "https://github.com/erikespinoza/ssh-relay"
  version "0.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/ssh-relay-helper-0.0.0/ssh-relay-helper-0.0.0-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/ssh-relay-helper-0.0.0/ssh-relay-helper-0.0.0-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "ssh_relay_helper"
  end

  test do
    assert_match "cookie_server_address", shell_output("#{bin}/ssh_relay_helper --help 2>&1", 2)
  end
end
