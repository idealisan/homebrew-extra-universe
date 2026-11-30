cask "wox" do
  arch arm: "arm64", intel: "amd64"

  version "2.5.0"
  sha256 arm:   "414f940b389a390391a0309dea6033f313842adc1f2c2c153303c3fcf7a62486",
         intel: "9782775263dd9dc1456cc5227e021c00ed9234875d4fbcb7027c0bb007d412a6"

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
