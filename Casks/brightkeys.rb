cask "brightkeys" do
  version "1.1.0"
  sha256 "3e8b65b752a418eca981a5abb7ec074b1ef39b45e2246bd66a442ea10c8be3b5"

  url "https://github.com/alaska14/brightkeys/releases/download/v#{version}/BrightKeys-#{version}.dmg",
      verified: "github.com/alaska14/brightkeys/"
  name "BrightKeys"
  desc "Restores F5 and F6 keyboard-backlight control"
  homepage "https://alaska14.github.io/monolab/brightkeys.html"

  livecheck do
    url "https://alaska14.github.io/monolab/updates.json"
    strategy :json do |json|
      json.dig("apps", "BrightKeys", "version")
    end
  end

  depends_on macos: ">= :monterey"

  app "BrightKeys.app"

  caveats <<~EOS
    BrightKeys is not notarized by Apple yet. On first launch, right-click the app in
    /Applications and choose Open, or allow it under System Settings > Privacy & Security.
  EOS

  zap trash: "~/Library/Preferences/com.monolab.brightkeys.plist"
end
