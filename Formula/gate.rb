class Gate < Formula
  desc "Local-first AI Agent and MCP gateway for cost limits, PII redaction, and audit"
  homepage "https://gate.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-arm64", using: :nounzip
      sha256 "04b7f9d55cb2add7b329b94225f21f4ad0421437cc9247b2d487db54ce6b6ef1"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-amd64", using: :nounzip
      sha256 "5c205b78f4b9a121cfb58df31c833f7939ddfca996174457f8b169494c6ae2bd"
    end
  end

  on_linux do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-arm64", using: :nounzip
      sha256 "7663a25402739305648810921e279b02173a2a734a518b2160524fd8c7f013f4"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-amd64", using: :nounzip
      sha256 "2b5d722b5e4a766bd9dd6e69aa5b3ad92e05a29513c9d81ad4b12accaa6946ce"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gate-#{os}-#{arch}" => "gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gate --version")
  end
end
