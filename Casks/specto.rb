cask "specto" do
  version "1.6.0"
  sha256 "9e2221aa5a0595e03fcde1f4720d0773045be62c58c160c850e97f7c4fd2a8ff"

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
