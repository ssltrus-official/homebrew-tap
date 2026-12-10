cask "code-sign-gui" do
  version "1.7.2"

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14541/gui/SSLTrusCodeSign-darwin-arm64-v1.7.2.zip"
    sha256 "376b194019ed71ccb517eaf1892221d94de3a27a9f9198a4a5ff770996aabd2c"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14541/gui/SSLTrusCodeSign-darwin-amd64-v1.7.2.zip"
    sha256 "921c4e3c07171124e6c0d2925a0d3ed69c3fd980f67578897e631c97dccfb9d7"
  end

  name "sslTrusCodeSign"
  desc "sslTrus code signing desktop application"
  homepage "https://www.ssltrus.cn/remotecodesigning/"

  container nested: "SSLTrusCodeSign.dmg"
  app "SSLTrusCodeSign.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-rd", "com.apple.quarantine", "/Applications/SSLTrusCodeSign.app"],
        sudo: true
  end
end
