cask "code-sign-gui" do
  version "1.6.4"

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/13558/gui/SSLTrusCodeSign-darwin-arm64-v1.6.4.zip"
    sha256 "0c0792e0a996c7d9384b6a07d529cad4e83f31fce0b2d1a7f6449fcca892681c"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/13558/gui/SSLTrusCodeSign-darwin-amd64-v1.6.4.zip"
    sha256 "6e09caa00e013cc9744b63ab38c769ecddb5b807808321df0188ab339af48d2c"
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
