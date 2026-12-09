class LeefastEval < Formula
  desc "Local-first prompt, skill, and MCP regression runner with multi-model diffs"
  homepage "https://eval.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-arm64", using: :nounzip
      sha256 "108d23360b72387f9d9af8ed63abf9933ee48dd6692b23ef3c246c90817f6c9e"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-darwin-amd64", using: :nounzip
      sha256 "283ad8c461fbd79cda75ebc94ef7132a0407d7586bd9c11c7559a096fb224461"
    end
  end

  on_linux do
    on_arm do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-arm64", using: :nounzip
      sha256 "33ca634bece46f0b4195d34efa7d6c8fe36309ac3e3693bc9dd3a9e015299c23"
    end

    on_intel do
      url "https://eval.leefast.com/api/v1/cli/downloads/leefast-eval-linux-amd64", using: :nounzip
      sha256 "6bace43f2039414f25728fbe960f6a99bd282693556b16951332b1bdca4b257c"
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
