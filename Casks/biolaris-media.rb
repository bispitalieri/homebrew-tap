cask "biolaris-media" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.1.10"
    sha256 arm:   "9038280f01a6f14f57e02d8bb9ed3438a848b2936372a9f09d38075056ccf34a",
           intel: "813a94eed1bf0852a3184140cbad7c59a75e64cab2bcef1c5b4d6d687236916c"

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
    version "1.1.10"
    sha256 "0bebdc71bf7d34cb9c4a89af96974b09bbdfd3de920d903624ffcbaff97015da"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_linux-amd64.AppImage"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    depends_on arch: :x86_64

    app_image "biolaris-media_#{version}_linux-amd64.AppImage", target: "Biolaris-Media.AppImage"
  end
end
