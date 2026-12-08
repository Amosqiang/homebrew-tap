cask "spacemux" do
  on_arm do
    version "0.4.4"
    sha256 "c1798bc4d37df7be34a2d6a0b3f4ae40cf53e4ad7eb3604c7b0e01b067250a17"

    url "https://github.com/Amosqiang/spacemux/releases/download/v#{version}/Spacemux-v#{version}-arm64.dmg"
  end
  on_intel do
    version "0.4.4"
    sha256 "88d69dcd9fac6f996755a128cfa2fa64815aebecc5f1e872fc0493b7b212b800"

    url "https://github.com/Amosqiang/spacemux/releases/download/v#{version}/Spacemux-v#{version}-universal.dmg"
  end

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
