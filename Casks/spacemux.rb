cask "spacemux" do
  version "0.4.0"
  sha256 "a6b528e5e6f4038c25852007e2704cbf11e31d712a0eebb76e45b8feef7828aa"

  url "https://github.com/Amosqiang/spacemux/releases/download/v#{version}/Spacemux-v#{version}-universal.dmg"
  name "Spacemux"
  desc "tmux for macOS Desktops — multi-Space sessions, Z-order, snapping & reminders"
  homepage "https://github.com/Amosqiang/spacemux"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Spacemux.app"
  binary "#{appdir}/Spacemux.app/Contents/MacOS/spacemux"

  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Spacemux.app"],
          must_succeed: false
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{appdir}/Spacemux.app"],
                     sudo: false
    end
  end

  zap trash: [
    "~/.config/spacemux",
    "~/Library/LaunchAgents/io.github.amosqiang.spacemux.plist",
    "~/Library/Preferences/io.github.amosqiang.spacemux.plist",
  ]
end
