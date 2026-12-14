cask "foldawake" do
  version "1.3.0"
  sha256 "09fc88891bf8ae5c4b4de3b55e96ef2a847bc6e2bc4539b1ea6c30b0a4f809e0"

  url "https://github.com/alaska14/foldawake/releases/download/v#{version}/FoldAwake-#{version}.dmg",
      verified: "github.com/alaska14/foldawake/"
  name "FoldAwake"
  desc "Clamshell mode without an external display"
  homepage "https://alaska14.github.io/monolab/foldawake.html"

  livecheck do
    url "https://alaska14.github.io/monolab/updates.json"
    strategy :json do |json|
      json.dig("apps", "FoldAwake", "version")
    end
  end

  depends_on macos: ">= :monterey"

  app "FoldAwake.app"

  caveats <<~EOS
    FoldAwake is not notarized by Apple yet. On first launch, right-click the app in
    /Applications and choose Open, or allow it under System Settings > Privacy & Security.
  EOS

  zap trash: "~/Library/Preferences/com.foldawake.app.plist"
end
