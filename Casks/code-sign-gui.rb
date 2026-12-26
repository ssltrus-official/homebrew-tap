cask "code-sign-gui" do
  version "1.7.4"

  on_arm do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15118/gui/SSLTrusCodeSign-darwin-arm64-v1.7.4.zip"
    sha256 "3864477662796f2fe43dbb6a6368d29a40cb6fcafde513b733e1c51b8f0e89dd"
  end

  on_intel do
    url "https://pccs.ssltrus.cn/oss-code-sign-client/15118/gui/SSLTrusCodeSign-darwin-amd64-v1.7.4.zip"
    sha256 "561302399cd86c52f2ac1e992899e1658da70cd265b1c7aa63d12157dcd26d89"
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
