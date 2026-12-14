cask "cleankeys" do
  version "1.2.0"
  sha256 "6377b95dead3e49585f3c60ec00595c9b9614167f4260bc655298f6b84eab98c"

  url "https://github.com/alaska14/cleankeys/releases/download/v#{version}/CleanKeys-#{version}.dmg",
      verified: "github.com/alaska14/cleankeys/"
  name "CleanKeys"
  desc "Silences the volume, brightness and keyboard-light HUDs"
  homepage "https://alaska14.github.io/monolab/cleankeys.html"

  livecheck do
    url "https://alaska14.github.io/monolab/updates.json"
    strategy :json do |json|
      json.dig("apps", "CleanKeys", "version")
    end
  end

  depends_on macos: ">= :monterey"

  app "CleanKeys.app"

  caveats <<~EOS
    CleanKeys is not notarized by Apple yet. On first launch, right-click the app in
    /Applications and choose Open, or allow it under System Settings > Privacy & Security.
  EOS

  zap trash: "~/Library/Preferences/com.monolab.cleankeys.plist"
end
