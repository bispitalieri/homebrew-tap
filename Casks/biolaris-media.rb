cask "biolaris-media" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.0.0"
    sha256 arm:   "4e193675b186d4a1de46b2ec5d167289d6a2461b9d192ba67ec22f2dea3f7921",
           intel: "c52b48fd4bd68a00f7bd802b3169dbaea959f85f0571b9803b5642ba0b763cc0"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_darwin-#{arch}.dmg"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    livecheck do
      url :url
      strategy :github_latest
    end

    auto_updates true

    app "Biolaris Media.app"

    uninstall_postflight_steps do
      run "/usr/bin/pkill",
          args:         ["-f", "Biolaris Media.app"],
          must_succeed: false
    end

    uninstall quit:   "io.github.bispitalieri.biolaris-media",
              delete: "~/Library/LaunchAgents/io.github.bispitalieri.biolaris-media.plist"

    zap trash: [
      "~/Library/Application Support/io.github.bispitalieri.biolaris-media",
      "~/Library/Caches/io.github.bispitalieri.biolaris-media",
      "~/Library/Preferences/io.github.bispitalieri.biolaris-media.plist",
      "~/Library/Saved Application State/io.github.bispitalieri.biolaris-media.savedState",
      "~/Library/WebKit/io.github.bispitalieri.biolaris-media",
    ]
  end
  on_linux do
    version "1.0.0"
    sha256 "3fd00d3adf7d715f8630bf902f13158d9d50db4bf2b791b2648cdf701bb506e1"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_linux-amd64.AppImage"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    depends_on arch: :x86_64

    app_image "biolaris-media_#{version}_linux-amd64.AppImage", target: "Biolaris-Media.AppImage"
  end
end
