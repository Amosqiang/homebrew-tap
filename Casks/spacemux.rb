cask "spacemux" do
  version "0.3.0"
  sha256 "883322d4fafaf7cc00926eeaa7b972b22cc6293e1c8cbd019da33dcefc7912e5"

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
