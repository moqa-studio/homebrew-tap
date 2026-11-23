class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.3/line-lx_0.4.3_darwin_arm64.tar.gz"
      sha256 "f30c6d536952bbaa79e5378ded66f7a4e36ed726aeae5071dea811fe2bca1396"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.3/line-lx_0.4.3_darwin_amd64.tar.gz"
      sha256 "bc20ce0d65b87eeae535f99edd602118535edf309e0971d297fa6af01fb9a0eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.3/line-lx_0.4.3_linux_arm64.tar.gz"
      sha256 "16ee3dcd808288ff8e653879bccf6c9fd2d80a68004f7eafdde954ba6fe65e51"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.3/line-lx_0.4.3_linux_amd64.tar.gz"
      sha256 "ca94962372b5779a89023f686773301b90753b4e5f50bdc7aec4cbafe9e63e2d"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
