cask "stirling-pdf" do
  version "3.5.0"
  sha256 "53e2cd9fd3b8b8beaaab7e6c2c929c80f6f355326418e6703790ed412e2afca9"

  url "https://github.com/Stirling-Tools/Stirling-PDF/releases/download/v#{version}/Stirling-PDF.jar",
      verified: "github.com/Stirling-Tools/Stirling-PDF/"
  name "Stirling PDF"
  desc "Robust, locally hosted web-based PDF manipulation tool using Docker"
  homepage "https://stirlingpdf.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  container type: :naked

  artifact "Stirling-PDF.jar", target: "#{appdir}/Stirling-PDF.jar"

  uninstall delete: "/Applications/Stirling-PDF.jar"

  zap trash: []

  caveats do
    depends_on_java "21"
    <<~EOS
      Launch Stirling-PDF.jar from the Applications folder by
      java -jar #{appdir}/Stirling-PDF.jar
    EOS
  end
end
