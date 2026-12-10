class Mox < Formula
  desc "Single-binary local node runtime, E2EE relay, and CLI control plane for Leefast Mox"
  homepage "https://mox.leefast.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_arm64.tar.gz"
      sha256 "6a43f13c295e5143bb8f26e676851afaa1a476888a7e7bbc2ba968d0dcca9e57"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_darwin_amd64.tar.gz"
      sha256 "1f8d866676ae9ce708de55297745c7c7c80f2a5e31b8fad9a8993ee1f77d5309"
    end
  end

  on_linux do
    on_arm do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_arm64.tar.gz"
      sha256 "7e1dff521cc890dc889681ba4bf5eb23a4dff241bf5f422c610c4ff98339cd57"
    end

    on_intel do
      url "https://mox.leefast.com/downloads/v0.1.0/mox_0.1.0_linux_amd64.tar.gz"
      sha256 "29ef06663bb6d88ab80d1a08be70b202012b1256ef17df230e2533610c2dc146"
    end
  end

  def install
    bin.install "mox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mox version")
  end
end
