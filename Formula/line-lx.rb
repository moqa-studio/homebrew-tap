class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.7/line-lx_0.4.7_darwin_arm64.tar.gz"
      sha256 "1303e45a83a9f660d4fc604d76103324e7658c756be8259c7006add5b589d1f9"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.7/line-lx_0.4.7_darwin_amd64.tar.gz"
      sha256 "8eb1a4955fa6e9356962814c6a932152dff60406c7617af57664facea29ab201"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.7/line-lx_0.4.7_linux_arm64.tar.gz"
      sha256 "721c67f0bca629483e31aadff5707728e6e234e9b653ed1d3e4fa786b8d686d0"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.7/line-lx_0.4.7_linux_amd64.tar.gz"
      sha256 "d87d673f7b9d41eb9a5ea3fa6c13c51cdc8e9a797bbbb9a2fbc8bed9bd7813ae"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
