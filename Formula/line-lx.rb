class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.5/line-lx_0.4.5_darwin_arm64.tar.gz"
      sha256 "a9ca018f3ff67659c62f7f044d0669af92ff4203748f56b8c8978984e4f7bbd3"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.5/line-lx_0.4.5_darwin_amd64.tar.gz"
      sha256 "ad6f2d0b84f6f3c476fae02795325f65cd7a86930667afc1a3e04d1f522ba715"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.5/line-lx_0.4.5_linux_arm64.tar.gz"
      sha256 "a82d4959e9a49d7c64de4f7d9a6c075d315125f1e41967ed4a4447dabc4149e8"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.5/line-lx_0.4.5_linux_amd64.tar.gz"
      sha256 "8376233113aeaafdbd6cbcd2a22f7e63c905db41289f43e519a4ffe80ec143db"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
