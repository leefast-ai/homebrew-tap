class LeefastEval < Formula
  desc "Local-first prompt, skill, and MCP regression runner with multi-model diffs"
  homepage "https://eval.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-arm64", using: :nounzip
      sha256 "541131b1bfe13912e6f035df102e2f67580462b3a35034760da97392840fe8fa"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-amd64", using: :nounzip
      sha256 "93cd2e76798a9c6280bc50b10416b54b7f6a1c768780f509b863cf05c773f4d7"
    end
  end

  on_linux do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-arm64", using: :nounzip
      sha256 "2c7091d04c4f14116f8f8e92e6730e8553914115d86ef8149f1f1420bacf9c65"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-amd64", using: :nounzip
      sha256 "8cf7aa874f39f771786065c1753e85f1fc55c278820cd8dd7026505a6e4aaf66"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-eval-#{os}-#{arch}" => "leefast-eval"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-eval --version")
  end
end
