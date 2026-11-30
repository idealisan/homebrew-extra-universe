cask "stash-nsfw" do
  version "0.32.0"
  sha256 :no_check

  url "https://github.com/stashapp/stash/releases/download/v#{version}/stash-macos"
  name "Stash-NSFW"
  desc "Web-based media collection organizer, written in Go"
  homepage "https://github.com/stashapp/stash"

  depends_on :macos
  depends_on formula: "ffmpeg"

  binary "stash-macos", target: "stash-nsfw"

  zap trash: [
    "/opt/homebrew/var/log/stash-nsfw.err",
    "/opt/homebrew/var/log/stash-nsfw.log",
    "/usr/local/var/log/stash-nsfw.err",
    "/usr/local/var/log/stash-nsfw.log",
    "~/.stash",
    "~/Library/Application Support/Stash",
  ]

  caveats <<~EOS
    To remove Stash-NSFW configuration files and logs after uninstalling, run:
      brew zap stash-nsfw
  EOS
end
