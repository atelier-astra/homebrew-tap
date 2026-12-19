cask "cadence" do
  version "2.0.0"
  sha256 "7cba970cdeac35245734ea506f11a3169b7f5bd009dc271a84a69196d4b0f3ab"

  url "https://github.com/atelier-astra/cadence/releases/download/v#{version}/Cadence-#{version}.dmg"
  name "Cadence"
  desc "Native macOS typing studio with 60fps Ghost Pace Caret and procedural mechanical switch DSP"
  homepage "https://atelier-astra.github.io/cadence/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Cadence.app"

  zap trash: [
    "~/Library/Application Support/Cadence",
    "~/Library/Preferences/com.atelierastra.cadence.plist",
  ]

  caveats <<~EOS
    Cadence is open-source and ad-hoc signed without Apple notarization.
    If macOS Gatekeeper warns on first launch, clear quarantine once:
      xattr -cr /Applications/Cadence.app
  EOS
end
