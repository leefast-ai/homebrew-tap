class Gate < Formula
  desc "Local-first AI Agent and MCP gateway for cost limits, PII redaction, and audit"
  homepage "https://gate.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-arm64", using: :nounzip
      sha256 "949d87ecd7e4ce23bbdd5e0505a4a9389fd1fce42d0f02975a7336c080e19a86"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-amd64", using: :nounzip
      sha256 "6bec6d70b532469f2f8be56c27303019a98339f4cd6d3b35b3a3dee7abcff7fc"
    end
  end

  on_linux do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-arm64", using: :nounzip
      sha256 "b911ea973831fd821694eeda49e8180f148c5d0eb91e57b9aaf229abb8c06cf1"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-amd64", using: :nounzip
      sha256 "95ccb8791d7724563b0057774ba15ce2fc5660baf9c8cf6ef611081dce467879"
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
