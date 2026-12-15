cask "specto" do
  version "1.10.0"
  sha256 "8aa4461e1c42a8931c7dcd7eebc2c14241365f6d45fe5d628af7b7d005a5bf1e"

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
