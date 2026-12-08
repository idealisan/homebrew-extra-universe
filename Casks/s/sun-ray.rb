cask "sun-ray" do
  version "0.20.24"
  sha256 "26b5f2244ae9041b57b165268ade2a9b4e34435a0ac44cbd228b6cf6dc9564b1"

  url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-#{version}-arm64.dmg"
  name "Sun Ray"
  desc "GUI client for Xray-core with an embedded proxy core"
  homepage "https://github.com/idealisan/sun-ray/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The release only ships an arm64 disk image (the build workflow builds
  # darwin/arm64 exclusively); Intel Macs need an arm64 build added upstream.
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Sun Ray.app"

  zap trash: [
    "~/Library/Application Support/com.idealisan.sunray",
    "~/Library/Preferences/com.idealisan.sunray.plist",
    "~/Library/Saved Application State/com.idealisan.sunray.savedState",
  ]
end
