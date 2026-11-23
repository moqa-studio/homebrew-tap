class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.2/line-lx_0.4.2_darwin_arm64.tar.gz"
      sha256 "1f51d5f90e0f07a28b4aef15e5e5a07b361dc69ccf1f2f87995caaef21de6b04"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.2/line-lx_0.4.2_darwin_amd64.tar.gz"
      sha256 "7c9853f1aeada6bb094476b1c7273d544e74c41f0250f5d887ba7dc55a29ad77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.2/line-lx_0.4.2_linux_arm64.tar.gz"
      sha256 "fca3501b302b77c5c3c79c79016b5304bf506b066ef855b317c87865d9994b41"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.2/line-lx_0.4.2_linux_amd64.tar.gz"
      sha256 "8024c215e9d64e15f43c4083d8e6aac6f86e49e17f9678ef225dfe611fd899e6"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
