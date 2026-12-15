cask "buvexa" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.1.10"
    sha256 arm:   "9038280f01a6f14f57e02d8bb9ed3438a848b2936372a9f09d38075056ccf34a",
           intel: "813a94eed1bf0852a3184140cbad7c59a75e64cab2bcef1c5b4d6d687236916c"

    url "https://github.com/bispitalieri/buvexa/releases/download/v#{version}/buvexa_#{version}_darwin-#{arch}.dmg"
    name "Buvexa"
    desc "Local-first conversion, image, audio, video, and PDF tools"
    homepage "https://github.com/bispitalieri/buvexa"

    livecheck do
      url :url
      strategy :github_latest
    end

    auto_updates true

    app "Buvexa.app"

    uninstall_postflight_steps do
      run "/usr/bin/pkill",
          args:         ["-f", "Buvexa.app"],
          must_succeed: false
    end

    uninstall quit:   "io.github.bispitalieri.buvexa",
              delete: "~/Library/LaunchAgents/io.github.bispitalieri.buvexa.plist"

    zap trash: [
      "~/Library/Application Support/io.github.bispitalieri.buvexa",
      "~/Library/Caches/io.github.bispitalieri.buvexa",
      "~/Library/Preferences/io.github.bispitalieri.buvexa.plist",
      "~/Library/Saved Application State/io.github.bispitalieri.buvexa.savedState",
      "~/Library/WebKit/io.github.bispitalieri.buvexa",
    ]
  end
  on_linux do
    version "1.1.10"
    sha256 "0bebdc71bf7d34cb9c4a89af96974b09bbdfd3de920d903624ffcbaff97015da"

    url "https://github.com/bispitalieri/buvexa/releases/download/v#{version}/buvexa_#{version}_linux-amd64.AppImage"
    name "Buvexa"
    desc "Local-first media conversion, image, audio, video, and PDF tools"
    homepage "https://github.com/bispitalieri/buvexa"

    depends_on arch: :x86_64

    app_image "buvexa_#{version}_linux-amd64.AppImage", target: "Buvexa.AppImage"
  end
end
