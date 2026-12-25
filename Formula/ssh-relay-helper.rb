# commit: d73366b6f918e83732537890500e6417926fcd2c
class SshRelayHelper < Formula
  desc "SSH ProxyCommand helper for the Google SSH-over-WebSocket relay protocol"
  homepage "https://github.com/erikespinoza/ssh-relay"
  version "2026.12.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/ssh-relay-helper-2026.12.25/ssh-relay-helper-2026.12.25-darwin-arm64.tar.gz"
      sha256 "b36f2f859e43cf9a373bdab1117fb4df33e7498a3f21c558339853c49d49cd43"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/ssh-relay-helper-2026.12.25/ssh-relay-helper-2026.12.25-linux-amd64.tar.gz"
      sha256 "775b5fa10e882e6476ddf597bd544e7130d428c95429767090150f43222c7243"
    end
  end

  def install
    bin.install "ssh_relay_helper"
  end

  test do
    assert_match "cookie_server_address", shell_output("#{bin}/ssh_relay_helper --help 2>&1", 2)
  end
end
