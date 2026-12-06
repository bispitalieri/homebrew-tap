cask "biolaris-media" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.0.1"
    sha256 arm:   "a22aa1d21283fb8e9c6aa28b4ac2fdc330ba33a5b81098046d7ec9f394cdee88",
           intel: "0ee666000234f6c78b1b105a2b1c2f4b29c5d16c723fb56bfc6092c9db89fb2d"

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
    version "1.0.1"
    sha256 "f18599431b933a3a17a519b32b84307d2235d6a9d90649b218aff86869b06676"

    url "https://github.com/bispitalieri/biolaris-media/releases/download/v#{version}/biolaris-media_#{version}_linux-amd64.AppImage"
    name "Biolaris Media"
    desc "Desktop media conversion and compression tools"
    homepage "https://github.com/bispitalieri/biolaris-media"

    depends_on arch: :x86_64

    app_image "biolaris-media_#{version}_linux-amd64.AppImage", target: "Biolaris-Media.AppImage"
  end
end
