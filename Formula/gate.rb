class Gate < Formula
  desc "Local-first AI Agent and MCP gateway for cost limits, PII redaction, and audit"
  homepage "https://gate.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-arm64", using: :nounzip
      sha256 "370ed2f5a1a0cddc4855cd45994821d8cb677be1b915e089a8fcee53f9a971a1"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-darwin-amd64", using: :nounzip
      sha256 "4634c9f85cd2b26339263ecda59e414b5125d4bde420a05d5fdeb0949a159b3c"
    end
  end

  on_linux do
    on_arm do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-arm64", using: :nounzip
      sha256 "ad8209087509cb6a72b426540e9b8e3e1affa6de8c7ea8dd06129b8b40500b7a"
    end

    on_intel do
      url "https://gate.leefast.com/api/v1/cli/downloads/gate-linux-amd64", using: :nounzip
      sha256 "ce31f014f5736dad635e0b0064d95e3641bc75256fe519c9f45040e6800edce7"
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
