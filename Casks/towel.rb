cask "towel" do
  version "0.5.0"
  sha256 "4fa4bde191bf7e5f85ea3f72738a47aacf0cdac892347656ffcd438852ebda51"

  url "https://github.com/BEX-Robotics/towel/releases/download/v#{version}/Towel-#{version}-macos-arm64.dmg"
  name "Towel"
  desc "Fast, native git client"
  homepage "https://github.com/BEX-Robotics/towel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "towel.app", target: "Towel.app"

  # The app is not notarized yet: without this, macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Towel.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.towel.towel.plist",
    "~/Library/Saved Application State/com.bexrobotics.towel.savedState",
  ]
end
