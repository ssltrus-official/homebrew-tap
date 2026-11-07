class CodeSignCli < Formula
  desc "sslTrus code signing command-line client"
  homepage "https://www.ssltrus.cn/remotecodesigning/"
  version "1.6.4"
  depends_on :macos

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/13558/cli/signtool-darwin-arm64-v1.6.4.zip"
    sha256 "1e3ef66ef22c1b68952a4bb075eaaa148e381ba941040a627f1845393d742d0d"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/13558/cli/signtool-darwin-amd64-v1.6.4.zip"
    sha256 "5c1173ac4acac4e3a6d2b6f77a4fb3c7c8ea1ec1240b16e4ebb624e9725eeeaf"
  end

  def install
    bin.install Dir["signtool-darwin-*"].first => "signtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signtool --version")
  end
end
