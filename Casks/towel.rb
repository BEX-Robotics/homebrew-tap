cask "towel" do
  version "0.4.0"
  sha256 "3184210e6870e786addce14c2be1414a1e668cf11f45032a56e235cb5d311b38"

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
