cask "macsoftx" do
  version "1.0.9"
  sha256 "b94bd8f38149211fd49ef2b4b9698f59bee8fd4c1fce55073ba3e8a5819cc74d"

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
