cask "linkandroid" do
  arch arm: "arm64", intel: "x64"

  version "snapshot"
  sha256 arm:   "3c1756219db13be4bcbf6cb8359a4e9318bcd4f526ded053e1d4603ea701c230",
         intel: "232acdccc0230de06cd8da08b059030e6972834fd26e62b5c0c334b906eb4613"

  url "https://github.com/modstart-lib/linkandroid/releases/download/v#{version}/LinkAndroid-#{version}-mac-#{arch}.dmg",
      verified: "github.com/modstart-lib/linkandroid/"
  name "LinkAndroid"
  desc "Easily Link Android and PC"
  homepage "https://linkandroid.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "LinkAndroid.app"

  zap trash: [
    "/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/C/LinkAndroid",
    "/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/C/LinkAndroid.helper.GPU",
    "/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/T/.LinkAndroid.gQuO6t",
    "/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/T/.LinkAndroid.PxXBHu",
    "~/Library/Application Support/linkandroid",
    "~/Library/Preferences/LinkAndroid.plist",
  ]
end
