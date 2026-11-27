cask "code-sign-gui" do
  version "1.7.0"

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14252/gui/SSLTrusCodeSign-darwin-arm64-v1.7.0.zip"
    sha256 "01cade5fa5b1b1c6aa670b76cc5dd762b28d6d39f52d800036ad0aabfa13d262"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/14252/gui/SSLTrusCodeSign-darwin-amd64-v1.7.0.zip"
    sha256 "f4557e297b9592a1d74a3f52efb6000ea40956493ef2379875b52da8d57a0d81"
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
