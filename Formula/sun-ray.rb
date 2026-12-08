class SunRay < Formula
  desc "Xray-core proxy client with a native GUI (Linux desktop build)"
  homepage "https://github.com/idealisan/sun-ray/"
  version "0.20.24"

  on_macos do
    # The macOS release is a GUI .app; the `sun-ray` cask installs it into
    # /Applications. This URL keeps the formula loadable on all systems.
    url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-darwin-arm64.zip"
    sha256 "3318d38bda8505a4b7f52c36fe9e86cb944143cce9839df2c96af388f8533252"
  end

  on_linux do
    on_intel do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-linux-amd64"
      sha256 "1f566d9b3208aef818e349291c0e582f545d67ccd4a027d0b0b3a2ac672002f2"
    end

    on_arm do
      # Upstream ships no native GUI binary for linux/arm64; the web UI build
      # is the closest desktop experience there.
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-arm64"
      sha256 "e38ed24166aa2d8f4f798b159552b7dd78ceaa5cd401dc4411a03b8f0eb0b5ea"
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
