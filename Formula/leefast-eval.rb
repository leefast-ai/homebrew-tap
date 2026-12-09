class LeefastEval < Formula
  desc "Local-first prompt, skill, and MCP regression runner with multi-model diffs"
  homepage "https://eval.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-arm64", using: :nounzip
      sha256 "a75bd661345865f020f7fe38a8052228171dede8246a7fd57fb804d1ba858724"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-amd64", using: :nounzip
      sha256 "38287249e38e21cc2e4e50516d3e978e4f48ef08742ade657df23e79adbfa857"
    end
  end

  on_linux do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-arm64", using: :nounzip
      sha256 "f6d5fb5b1606abda55e3b41c829f69b7ee27541a30bc33f163563155ac656a1f"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-amd64", using: :nounzip
      sha256 "f4a4c8fb7e13cac24f1b85ac51d188ae43d785646d650454e104d734a82e0bd9"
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
