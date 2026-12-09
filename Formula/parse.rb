class Parse < Formula
  desc "Layout-aware PDF and document parser CLI for LLM-ready Markdown and JSON"
  homepage "https://parse.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://parse.leefast.com/downloads/parse-darwin-arm64", using: :nounzip
      sha256 "51cb61f98178b4d7257c8781d2cc9312cf8e83ef11a800ae104fb21bc20acfdb"
    end

    on_intel do
      url "https://parse.leefast.com/downloads/parse-darwin-amd64", using: :nounzip
      sha256 "8ff112075826ddf5aaac7d74ef122c66b31bae0932b0d0fac994c4a2536e0598"
    end
  end

  on_linux do
    on_arm do
      url "https://parse.leefast.com/downloads/parse-linux-arm64", using: :nounzip
      sha256 "9cf2b9abac72b9e7b3f6deda556ffe4ecefd1855f00466c098802bc26ebc62e5"
    end

    on_intel do
      url "https://parse.leefast.com/downloads/parse-linux-amd64", using: :nounzip
      sha256 "37d03cd058efcfa511b545b395e73757ce35a3ca20197f270282687c076af34c"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "parse-#{os}-#{arch}" => "parse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parse --version")
  end
end
