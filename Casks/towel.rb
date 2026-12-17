cask "towel" do
  version "0.3.2"
  sha256 "1e4c2956b5419d651b3df73c342a6aad18a38ab627c73e60170d888f34c68492"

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
