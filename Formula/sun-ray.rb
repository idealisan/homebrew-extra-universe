class SunRay < Formula
  desc "Xray-core proxy client with a native GUI (Linux desktop build)"
  homepage "https://github.com/idealisan/sun-ray/"
  version "0.20.22"

  on_macos do
    # The macOS release is a GUI .app; the `sun-ray` cask installs it into
    # /Applications. This URL keeps the formula loadable on all systems.
    url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-darwin-arm64.zip"
    sha256 "042660260689505c5951bf210c7287d7bac9b0bbcd1f04f4b09f3c2002d8c12e"
  end

  on_linux do
    on_intel do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-linux-amd64"
      sha256 "762c89704395fef1aece7ff4ae15378378fb47599da52deaf3c458b73ed550af"
    end

    on_arm do
      # Upstream ships no native GUI binary for linux/arm64; the web UI build
      # is the closest desktop experience there.
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-arm64"
      sha256 "f25a9aaae246ef8a609a67b8f99b4b01b255d42a0e339a3d8861e5a20f66800b"
    end
  end

  def install
    on_macos do
      prefix.install Dir["Sun Ray.app"]
      bin.mkpath
      (bin/"sun-ray").write <<~SH
        #!/bin/sh
        exec open "#{prefix}/Sun Ray.app" "$@"
      SH
      chmod 0755, bin/"sun-ray"
    end

    on_linux do
      bin.install cached_download => "sun-ray"
      chmod 0755, bin/"sun-ray"
    end
  end

  def caveats
    return unless OS.linux? && Hardware::CPU.arm?

    "Upstream has no native GUI binary for linux/arm64; the web UI build was installed as `sun-ray` (default: http://127.0.0.1:3785)."
  end

  test do
    on_linux do
      assert_match version.to_s, shell_output("#{bin}/sun-ray -version")
    end
  end
end
