class SunRayNogui < Formula
  desc "Headless Xray-core proxy client (Linux servers, no user interface)"
  homepage "https://github.com/idealisan/sun-ray/"
  version "0.20.24"

  on_macos do
    # Upstream only builds the headless variant for Linux. This URL keeps the
    # formula loadable on all systems; the installed helper explains that.
    url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-darwin-arm64.zip"
    sha256 "3318d38bda8505a4b7f52c36fe9e86cb944143cce9839df2c96af388f8533252"
  end

  on_linux do
    on_arm do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-nogui-linux-arm64"
      sha256 "37586fbb0badc04a8e943a70367c6765d2ce05a32b16a6333c6aad90a79c1919"
    end

    on_intel do
      url "https://github.com/idealisan/sun-ray/releases/download/v#{version}/sun-ray-nogui-linux-amd64"
      sha256 "fe40aa07c1e6ce94d81cd07cf26d0072c34f7beed07e176d351c71ad21d87dcb"
    end
  end

  def install
    on_macos do
      bin.mkpath
      (bin/"sun-ray-nogui").write <<~SH
        #!/bin/sh
        echo "sun-ray-nogui is Linux-only. On macOS use: brew install --cask sun-ray" >&2
        exit 1
      SH
      chmod 0755, bin/"sun-ray-nogui"
    end

    on_linux do
      # Reads the same sunray.json as the GUI build; logs go to stdout.
      bin.install cached_download => "sun-ray-nogui"
      chmod 0755, bin/"sun-ray-nogui"
    end
  end

  def caveats
    "Run with: sun-ray-nogui -config /etc/sunray.json"
  end

  test do
    on_linux do
      assert_match version.to_s, shell_output("#{bin}/sun-ray-nogui -version")
    end
  end
end
