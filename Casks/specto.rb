cask "specto" do
  version "1.14.1"
  sha256 "77fb85d26f8bf93585817f9aa5b4e70d06070edd556bf21c918a84f26febb2b1"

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
