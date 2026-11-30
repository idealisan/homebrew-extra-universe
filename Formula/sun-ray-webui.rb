class SunRayWebui < Formula
  desc "Xray-core proxy client with an embedded browser UI (Linux)"
  homepage "https://github.com/idealisan/sun-ray/"
  version "0.20.22"

  on_macos do
    # Upstream only builds the web UI variant for Linux. This URL keeps the
    # formula loadable on all systems; the installed helper explains that.
    url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-darwin-arm64.zip"
    sha256 "042660260689505c5951bf210c7287d7bac9b0bbcd1f04f4b09f3c2002d8c12e"
  end

  on_linux do
    on_arm do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-arm64"
      sha256 "f25a9aaae246ef8a609a67b8f99b4b01b255d42a0e339a3d8861e5a20f66800b"
    end

    on_intel do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-webui-linux-amd64"
      sha256 "af3a551275e64957c20660d5b4846f24894c67b30f01395b9b91634488da89f3"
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
