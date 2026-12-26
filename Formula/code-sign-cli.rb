class CodeSignCli < Formula
  desc "sslTrus code signing command-line client"
  homepage "https://www.ssltrus.cn/remotecodesigning/"
  version "1.7.4"
  depends_on :macos

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15118/cli/signtool-darwin-arm64-v1.7.4.zip"
    sha256 "e3fb6c0b3c25d5ebe343bada9ebfc2049a9160473e0035a1b04ad8178f51c145"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15118/cli/signtool-darwin-amd64-v1.7.4.zip"
    sha256 "d4ee34a382c5f84570a98e182d80c774c972759d205199052223ddfb7c3450c6"
  end

  def install
    bin.install Dir["signtool-darwin-*"].first => "signtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signtool --version")
  end
end
