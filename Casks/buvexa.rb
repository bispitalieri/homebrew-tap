cask "buvexa" do
  on_macos do
    arch arm: "aarch64", intel: "x64"

    version "1.1.13"
    sha256 arm:   "6b95963f4e5f954f2164695ac841c431a63ef082ec94d3dde953ef61b75b4156",
           intel: "2962b201fbd6e8a947092729909e3bf81efe6a9c5c16c4b3d5fca39ac5e9cf17"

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
    version "1.1.13"
    sha256 "5276c47e94450163ed0e377b3c1e4031a638be64443b141b4c9b530f1c8b9d24"

    url "https://github.com/bispitalieri/buvexa/releases/download/v#{version}/buvexa_#{version}_linux-amd64.AppImage"
    name "Buvexa"
    desc "Desktop conversion and compression tools"
    homepage "https://github.com/bispitalieri/buvexa"

    depends_on arch: :x86_64

    app_image "buvexa_#{version}_linux-amd64.AppImage", target: "Buvexa.AppImage"
  end
end
