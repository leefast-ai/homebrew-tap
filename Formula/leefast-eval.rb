class LeefastEval < Formula
  desc "Local-first prompt, skill, and MCP regression runner with multi-model diffs"
  homepage "https://eval.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-arm64", using: :nounzip
      sha256 "f307f88495a4053e5db1554839e679174ad8941d949dcf90f042b7ff5fc4f912"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-amd64", using: :nounzip
      sha256 "e2d383fe72fd745e5bb27fe1287989ec6d58c72d6251ae9ca24b2d748c0a3f7e"
    end
  end

  on_linux do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-arm64", using: :nounzip
      sha256 "f71f4b10cfaf41e6766d2114722246751d2e5d969c2a9a6cf5220d7528918082"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-amd64", using: :nounzip
      sha256 "63b68b99048006a9bb42514a8b168b2769fdcedbe848288c8f2f0b6ee4cf7c9f"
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
