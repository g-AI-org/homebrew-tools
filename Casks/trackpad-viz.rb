cask "trackpad-viz" do
  version "0.1.1"

  name "Trackpad Viz"
  desc "GPU-accelerated multi-touch trackpad finger visualizer for Linux and macOS"
  homepage "https://github.com/g-AI-org/trackpad-viz"

  on_macos do
    sha256 "931b56b44e0f8aba8279180f29e60c2c4679a057ad9cc871a3b21f26699bd85c"

    url "https://github.com/g-AI-org/trackpad-viz/releases/download/v#{version}/trackpad-viz-v#{version}-macos-universal.zip"

    depends_on macos: ">= :ventura"

    app "Trackpad Viz.app"
    binary "#{appdir}/Trackpad Viz.app/Contents/MacOS/trackpad-viz"

    caveats <<~EOS
      Trackpad Viz is ad-hoc signed rather than Apple-notarized.
      If macOS Gatekeeper blocks the first launch from Applications or Spotlight,
      approve it once in System Settings -> Privacy & Security -> Open Anyway.
    EOS
  end

  on_linux do
    sha256 "78f073ad4303e266e3704e7bfb2b6652cf34c6857f105ef769d5779387f85a72"

    url "https://github.com/g-AI-org/trackpad-viz/releases/download/v#{version}/trackpad-viz-v#{version}-x86_64-unknown-linux-gnu.tar.gz"

    depends_on arch: :x86_64
    depends_on formula: [
      "mesa",
      "wayland",
    ]

    binary "trackpad-viz"
  end

  zap trash: "~/.config/trackpad-viz"
end
