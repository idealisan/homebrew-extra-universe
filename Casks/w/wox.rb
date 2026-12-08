cask "wox" do
  arch arm: "arm64", intel: "amd64"

  version "2.5.1"
  sha256 arm:   "7d18207c5ec0976360cd407a87f28d1c3314b7a8c7a6116e9324c53412421a19",
         intel: "eb8e29f7b489925633cafb69f2e4be52807cb860981913b516c84a5c6c3960ab"

  url "https://github.com/Wox-launcher/Wox/releases/download/v#{version.csv.first}/wox-mac-#{arch}.dmg"
  name "Wox"
  desc "Cross-platform launcher that simply works"
  homepage "https://github.com/Wox-launcher/Wox"

  livecheck do
    url "https://github.com/Wox-launcher/Wox/releases"
    regex(%r{/v?(\d+(?:\.\d+)+)(-beta\.\d)?/wox-mac-#{arch}\.dmg$}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        "#{match[1]}#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "Wox.app"

  zap trash: []
end
