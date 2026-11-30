cask "zulu-jdk11" do
  version "11.0.27,11.80.21"
  sha256 "7f680681920674ffdd7eefe8d71f747f71a9eccd4884efca1005d0dd102e18bb"

  url "https://cdn.azul.com/zulu/bin/zulu#{version.csv.second}-ca-jdk#{version.csv.first}-macosx_x64.zip"
  name "Azul Zulu JDK 11"
  desc "OpenJDK distribution from Azul Systems"
  homepage "https://www.azul.com/downloads/"

  livecheck do
    url :homepage
    strategy :page_match do |page|
      match = page.match(/zulu(\d+\.\d+\.\d+)-ca-jdk(\d+\.\d+\.\d+)-macosx_x64\.zip/i)
      next if match.nil?

      "#{match[2]},#{match[1]}"
    end
  end

  depends_on :macos

  artifact "zulu-11.jdk", target: "/Library/Java/JavaVirtualMachines/zulu-11.jdk"

  zap trash: [
    "~/Library/Preferences/com.azul.zulu.11.plist",
  ]

  caveats <<~EOS
    To use this JDK, you may need to set JAVA_HOME:
      export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home
  EOS
end
