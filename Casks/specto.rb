cask "specto" do
  version "1.12.0"
  sha256 "57b57e06297eef4b8f571bb239f30f0734b8a043bbbc58d395f0c234e55e7885"

  url "https://github.com/czubaker/Specto/releases/download/#{version}/Specto-#{version}.dmg"
  name "Specto"
  desc "Native YouTube and YouTube Music client"
  homepage "https://github.com/czubaker/Specto"

  livecheck do
    url "https://raw.githubusercontent.com/czubaker/Specto/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Specto.app"

  # Specto is ad-hoc signed, not notarized: without this, its first launch
  # stops at "can't be verified" until Open Anyway in System Settings.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Specto.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Scripts/com.czubaker.Specto",
    "~/Library/Containers/com.czubaker.Specto",
  ]
end
