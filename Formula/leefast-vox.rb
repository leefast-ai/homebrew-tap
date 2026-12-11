class LeefastVox < Formula
  desc "Audio and video transcription, subtitles and dubbing CLI"
  homepage "https://vox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://vox.leefast.com/downloads/leefast-vox-darwin-arm64", using: :nounzip
      sha256 "3439529da8db0c9fe40e13610248fb59c81d247ae1532e80080bd0d80e2d596f"
    end

    on_intel do
      url "https://vox.leefast.com/downloads/leefast-vox-darwin-amd64", using: :nounzip
      sha256 "6a3667c0c67da85184fae896a702207065be4ca23b1907304cb8b6ec6ae9c88e"
    end
  end

  on_linux do
    on_arm do
      url "https://vox.leefast.com/downloads/leefast-vox-linux-arm64", using: :nounzip
      sha256 "9e64716e1b5a51834a15b339da2abae8eedeb824af9cb30418c296c1caefd6a5"
    end

    on_intel do
      url "https://vox.leefast.com/downloads/leefast-vox-linux-amd64", using: :nounzip
      sha256 "e8e928cd336c5dfb6f28e5e837e17392a008e58970e479bffb7fbc469d94542a"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "leefast-vox-#{os}-#{arch}" => "leefast-vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leefast-vox --version")
  end
end
