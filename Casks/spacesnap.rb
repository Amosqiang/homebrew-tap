cask "spacesnap" do
  version "0.1.0"
  sha256 "3a431e23f5db1c0cf20373617b4598a410560d7ee6243307593cc5d30986696a"

  url "https://github.com/Amosqiang/spacesnap/releases/download/v#{version}/SpaceSnap-v#{version}-universal.dmg"
  name "SpaceSnap"
  desc "Ultra-fast multi-Space workspace snapshot and window snapping engine"
  homepage "https://github.com/Amosqiang/spacesnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "SpaceSnap.app"
  binary "#{appdir}/SpaceSnap.app/Contents/MacOS/spacesnap"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SpaceSnap.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/spacesnap",
    "~/Library/LaunchAgents/io.github.amosqiang.spacesnap.plist",
    "~/Library/Preferences/io.github.amosqiang.spacesnap.plist",
  ]
end
