class SunRayWebui < Formula
  desc "Xray-core proxy client with an embedded browser UI (Linux)"
  homepage "https://github.com/idealisan/sun-ray/"
  version "0.20.24"

  on_macos do
    # Upstream only builds the web UI variant for Linux. This URL keeps the
    # formula loadable on all systems; the installed helper explains that.
    url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-darwin-arm64.zip"
    sha256 "3318d38bda8505a4b7f52c36fe9e86cb944143cce9839df2c96af388f8533252"
  end

  on_linux do
    on_arm do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-arm64"
      sha256 "e38ed24166aa2d8f4f798b159552b7dd78ceaa5cd401dc4411a03b8f0eb0b5ea"
    end

    on_intel do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-amd64"
      sha256 "2861aaf895ab46d7e24014b5a223c8fb13f19c393534287018c9087c85493163"
    end
  end

  def install
    on_macos do
      bin.mkpath
      (bin/"sun-ray-webui").write <<~SH
        #!/bin/sh
        echo "sun-ray-webui is Linux-only. On macOS use: brew install --cask sun-ray" >&2
        exit 1
      SH
      chmod 0755, bin/"sun-ray-webui"
    end

    on_linux do
      bin.install cached_download => "sun-ray-webui"
      chmod 0755, bin/"sun-ray-webui"
    end
  end

  def caveats
    "Run with: sun-ray-webui -config /etc/sunray.json, then open http://127.0.0.1:3785"
  end

  test do
    on_linux do
      assert_match version.to_s, shell_output("#{bin}/sun-ray-webui -version")
    end
  end
end
