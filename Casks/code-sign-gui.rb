cask "code-sign-gui" do
  version "1.8.1"

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15281/gui/SSLTrusCodeSign-darwin-arm64-v1.8.1.zip"
    sha256 "5cedf387376dcec91ec952b4d7a9dc5676d57dcde47bc3f5985593c0c0b91f60"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15281/gui/SSLTrusCodeSign-darwin-amd64-v1.8.1.zip"
    sha256 "775f7b7be1abb0c3b0b25695e7c96f4884ef5f7f07fa6554b3fdd957e26df963"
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
