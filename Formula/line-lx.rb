class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.4/line-lx_0.4.4_darwin_arm64.tar.gz"
      sha256 "53af4e95e00cd0c9e69b6b74f46f3293be701b5eddc3f1cd4e5cc967e1796d42"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.4/line-lx_0.4.4_darwin_amd64.tar.gz"
      sha256 "56de37e64ecf32912c54846a48852f808c5e836763e5581cb1ff3d009f0399c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.4/line-lx_0.4.4_linux_arm64.tar.gz"
      sha256 "62dff6535e3454bbb7d4f270cf660b02b3aea910f56a8b09efb86c7e17aa98ff"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.4/line-lx_0.4.4_linux_amd64.tar.gz"
      sha256 "533f4fa981ff3d74f382fa1d3df4d3500e6b66a1f2555590d684b95974a45bbf"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
