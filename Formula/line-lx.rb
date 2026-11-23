class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.1/line-lx_0.4.1_darwin_arm64.tar.gz"
      sha256 "d51f4bf6b553791a96ceb26b25abe21432c426cca61da86796327587649d867d"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.1/line-lx_0.4.1_darwin_amd64.tar.gz"
      sha256 "f36486bb25b7f32fcd73594747453ddeb5e5f091556f5a37ffcf6c13c799f9c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.1/line-lx_0.4.1_linux_arm64.tar.gz"
      sha256 "5bafb1138bd45749760df74bc942c073385162826043708901a49a9358e604c1"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.1/line-lx_0.4.1_linux_amd64.tar.gz"
      sha256 "f677e8bb6b75c29bc611bac0525d223a0b65e78ad5cbd2709cddc92dd9e41d21"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
