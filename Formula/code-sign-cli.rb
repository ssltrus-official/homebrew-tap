class CodeSignCli < Formula
  desc "sslTrus code signing command-line client"
  homepage "https://www.ssltrus.cn/remotecodesigning/"
  version "1.8.1"
  depends_on :macos

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15281/cli/signtool-darwin-arm64-v1.8.1.zip"
    sha256 "8728c4c65fff6d57e633c9ea6cf20c7a4ead85343ae4658e9025d2a2473a9bc2"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15281/cli/signtool-darwin-amd64-v1.8.1.zip"
    sha256 "f995e9483e3ddaa50d75bee7973c5131e1af2ce1b605fc17411d2bcbc97184b7"
  end

  def install
    bin.install Dir["signtool-darwin-*"].first => "signtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signtool --version")
  end
end
