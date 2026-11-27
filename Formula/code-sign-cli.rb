class CodeSignCli < Formula
  desc "sslTrus code signing command-line client"
  homepage "https://www.ssltrus.cn/remotecodesigning/"
  version "1.7.0"
  depends_on :macos

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14252/cli/signtool-darwin-arm64-v1.7.0.zip"
    sha256 "9db3498d7bc7d7b755f22d53bcb6d077af8e6671befa4aa478ab15ca347e1277"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14252/cli/signtool-darwin-amd64-v1.7.0.zip"
    sha256 "4bb1bdcb6dc17cefcf842fcfddea6f0ef02d622c02df2a8f52e1f4b8c4c18e7f"
  end

  def install
    bin.install Dir["signtool-darwin-*"].first => "signtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signtool --version")
  end
end
