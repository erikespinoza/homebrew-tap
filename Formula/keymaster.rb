# commit: b2e2748cf3415c8ecd95bae0d5fe4290c78e2292
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.12.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.11/keymaster-2026.12.11-darwin-arm64.tar.gz"
      sha256 "42dbd8a5b0a8948461334e5eacf5295fbac40010eeb30724e11771c44a9548fc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.11/keymaster-2026.12.11-linux-amd64.tar.gz"
      sha256 "ff1a28912246e4cffaa7ddbe94c030125ee06d7a15f7a48b650aeb324efe8218"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
