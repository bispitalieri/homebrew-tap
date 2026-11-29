cask "biolaris-media" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "0.1.9"
    sha256 arm:   "0604bed280e9273064bd6264f84e0854926491d5f8655d0cae696a284f76536e",
           intel: "f42909c2bd2d9ec3a05954d190763389539dbab6dd29583f02599882a57bf15a"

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
    version "0.1.9"
    sha256 "7ea2d1bfd10b8ca19105fb4e44b74f1ff5b43aebeafa5f32e747f1c9fea6076a"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_linux-amd64.AppImage"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    depends_on arch: :x86_64

    app_image "biolaris-media_#{version}_linux-amd64.AppImage", target: "Biolaris-Media.AppImage"
  end
end
