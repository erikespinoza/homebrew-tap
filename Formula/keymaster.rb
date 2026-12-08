# commit: c9bedca1ebf9772bb8c8133699a43aa401c00b53
class Keymaster < Formula
  desc "Keymaster client for short-lived certificate management"
  homepage "https://github.com/Cloud-Foundations/keymaster"
  version "2026.12.07"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.07/keymaster-2026.12.07-darwin-arm64.tar.gz"
      sha256 "a18189fedd2d6d604b8120b8c1cc22b5db2a99ab97c75c62d8e7f1fe2551b429"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/erikespinoza/homebrew-tap/releases/download/keymaster-2026.12.07/keymaster-2026.12.07-linux-amd64.tar.gz"
      sha256 "31311e572106f6626303bde561faa04e80f418f848df3ee9905452686dae241f"
    end
  end

  def install
    bin.install "keymaster"
  end

  test do
    system "#{bin}/keymaster", "--help"
  end
end
