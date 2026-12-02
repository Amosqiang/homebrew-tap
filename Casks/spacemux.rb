cask "spacemux" do
  on_arm do
    version "0.4.2"
    sha256 "d218794b505a4ad1fc28d89be93ddb999982f4681a7df5bde1876bdea4522e3e"

    url "https://github.com/Amosqiang/spacemux/releases/download/v#{version}/Spacemux-v#{version}-arm64.dmg"
  end
  on_intel do
    version "0.4.1"
    sha256 "285f381d71da8ca09753baa8c2f88124aed4937dfb95cb0cdfeee2f11fe7af7e"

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
