cask "macsoftx" do
  version "1.0.17"
  sha256 "ac632741c61814c74c6480c11980867f1902847682ac8edec0e021ded64c0b43"

  url "https://github.com/Jimmyzxk/MacSoftX/releases/download/v#{version}/MacsoftX-#{version}.dmg"
  name "Macsoft X"
  desc "Mac 菜单栏软件更新管理器"
  homepage "https://github.com/Jimmyzxk/MacSoftX"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Macsoft X.app"

  uninstall quit: "io.github.jimmyzxk.macsoftx"

  zap trash: [
    "~/Library/Application Support/upmac",
    "~/Library/Preferences/io.github.jimmyzxk.macsoftx.plist",
  ]

  caveats <<~EOS
    Macsoft X 未经 Apple 公证。首次打开若被 Gatekeeper 拦截，可执行：
      xattr -dr com.apple.quarantine "/Applications/Macsoft X.app"
    或在「系统设置 → 隐私与安全性」中点击「仍要打开」。
  EOS
end
