class CodeSignCli < Formula
  desc "sslTrus code signing command-line client"
  homepage "https://www.ssltrus.cn/remotecodesigning/"
  version "1.7.2"
  depends_on :macos

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14541/cli/signtool-darwin-arm64-v1.7.2.zip"
    sha256 "409a5af75f7ee9d047eea6dd668a8435b590eac7f9d9528868f6cdfda34f5bbc"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14541/cli/signtool-darwin-amd64-v1.7.2.zip"
    sha256 "478f2ebe972d33969f072448d1aed5f96037dfb121f696bdb43698da6cb1585b"
  end

  def install
    bin.install Dir["signtool-darwin-*"].first => "signtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signtool --version")
  end
end
