class LineLx < Formula
  desc "Put your company's agent plugins on this machine"
  homepage "https://github.com/moqa-studio/line-lx-cli"
  version "0.4.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.6/line-lx_0.4.6_darwin_arm64.tar.gz"
      sha256 "9ef3a29aacd4fe00206ca29f713277e3f16044560b487af7213e257cab72549e"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.6/line-lx_0.4.6_darwin_amd64.tar.gz"
      sha256 "e0cfffbe94e710b5189667690a3934b413f0297552b190a66cb1ee7b4f89f63b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.6/line-lx_0.4.6_linux_arm64.tar.gz"
      sha256 "14cb1847e3ae36b1ce6f6b6ee1c9a928d1819bda748f272231eebaa94b0883f0"
    end
    on_intel do
      url "https://github.com/moqa-studio/line-lx-cli/releases/download/v0.4.6/line-lx_0.4.6_linux_amd64.tar.gz"
      sha256 "b90c96765ed9331b8ea805b486e8a8b8c4692cd0c67c6c791d62a0964acbf634"
    end
  end

  def install
    bin.install "line-lx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line-lx --version")
  end
end
