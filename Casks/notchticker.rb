cask "notchticker" do
  version "1.0.0"
  sha256 "7a8dad92c806266cf60b391c0fad2d25c783999960e5d684a76cdd80ea91bf86"

  url "https://github.com/atelier-astra/notchticker/releases/download/v#{version}/NotchTicker-#{version}.dmg"
  name "NotchTicker"
  desc "Native macOS stock market notch & menu bar instrument (Xetra .DE, US, pre/after-hours)"
  homepage "https://github.com/atelier-astra/notchticker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "NotchTicker.app"

  zap trash: [
    "~/Library/Application Support/NotchTicker",
    "~/Library/Preferences/com.atelierastra.notchticker.plist",
  ]

  caveats <<~EOS
    NotchTicker is open-source and ad-hoc signed without Apple notarization.
    If macOS Gatekeeper warns on first launch, clear quarantine once:
      xattr -cr /Applications/NotchTicker.app
  EOS
end
