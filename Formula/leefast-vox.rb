class LeefastVox < Formula
  desc "Audio and video transcription, subtitles and dubbing CLI"
  homepage "https://vox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://vox.leefast.com/downloads/leefast-vox-darwin-arm64", using: :nounzip
      sha256 "c19e40ae6f5fbd926ec4b7f7b08c1ef4681f41e9d7c46558efb7e06eb3ea99f3"
    end

    on_intel do
      url "https://vox.leefast.com/downloads/leefast-vox-darwin-amd64", using: :nounzip
      sha256 "636de50f8d8b45a1d9e84dfc2d4b258705bcbe4ab70bf4fc6b4a928188846b7c"
    end
  end

  on_linux do
    on_arm do
      url "https://vox.leefast.com/downloads/leefast-vox-linux-arm64", using: :nounzip
      sha256 "8da3dc4458f85e4afbdcea7b7c89d5db35cff1b6cc29a5408d0b87ce839aaa63"
    end

    on_intel do
      url "https://vox.leefast.com/downloads/leefast-vox-linux-amd64", using: :nounzip
      sha256 "05464d4f66e174e625767141175b1c20eb52373cdd0466f5c9ede62d1dfebb9f"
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
