cask "chargewatts" do
  version "1.3.0"
  sha256 "b648823446a045d29278503779e45a83175fea75cf94a7a654c6b946a38f1390"

  url "https://github.com/alaska14/chargewatts/releases/download/v#{version}/ChargeWatts-#{version}.dmg",
      verified: "github.com/alaska14/chargewatts/"
  name "ChargeWatts"
  desc "Battery icon replacement that shows live charger wattage"
  homepage "https://alaska14.github.io/monolab/chargewatts.html"

  livecheck do
    url "https://alaska14.github.io/monolab/updates.json"
    strategy :json do |json|
      json.dig("apps", "ChargeWatts", "version")
    end
  end

  depends_on macos: ">= :monterey"

  app "ChargeWatts.app"

  caveats <<~EOS
    ChargeWatts is not notarized by Apple yet. On first launch, right-click the app in
    /Applications and choose Open, or allow it under System Settings > Privacy & Security.
  EOS

  zap trash: "~/Library/Preferences/com.monolab.chargewatts.plist"
end
