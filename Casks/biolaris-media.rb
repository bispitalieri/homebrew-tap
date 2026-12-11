cask "biolaris-media" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.1.9"
    sha256 arm:   "8e4d6a49ff51532e2ecf17dbfd6aa64781615648626e480712a6d555889e3d73",
           intel: "6fba31b2de13c94eb960523b70ed4f65871b0b48355b89c8eebedba45e2371bc"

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
    version "1.1.9"
    sha256 "a3aa761a86619cbeed68b155f47553769b309c174183748f6c7948a85000ce3c"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_linux-amd64.AppImage"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    depends_on arch: :x86_64

    app_image "biolaris-media_#{version}_linux-amd64.AppImage", target: "Biolaris-Media.AppImage"
  end
end
