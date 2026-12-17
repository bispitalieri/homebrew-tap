cask "buvexa" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.1.11"
    sha256 arm:   "15c2905f4ba8e5453587c1792c8adaac91c4f4ba209eeb02704111be2e767b75",
           intel: "12d440a21241c0eab2c78bb8f2e9030cd9b630266cd8032eb19a1d0e7d1f7038"

    url "https://github.com/bispitalieri/buvexa/releases/download/v#{version}/buvexa_#{version}_darwin-#{arch}.dmg"
    name "Buvexa"
    desc "Desktop conversion and compression tools"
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
    version "1.1.11"
    sha256 "bdc296824d96930019dd7b3baff60dc8d72e246e7ce77aa143f7095c583a5543"

    url "https://github.com/bispitalieri/buvexa/releases/download/v#{version}/buvexa_#{version}_linux-amd64.AppImage"
    name "Buvexa"
    desc "Desktop conversion and compression tools"
    homepage "https://github.com/bispitalieri/buvexa"

    depends_on arch: :x86_64

    app_image "buvexa_#{version}_linux-amd64.AppImage", target: "Buvexa.AppImage"
  end
end
