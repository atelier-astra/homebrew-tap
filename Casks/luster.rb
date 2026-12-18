cask "luster" do
  version "3.0.0"
  sha256 "6b3cb85549798c14f680f43f2a6e68df918b878d75a041a434c3cab9c82870f2"

  url "https://github.com/kevin123george/luster/releases/download/v#{version}/Luster-#{version}.dmg"
  name "Luster"
  desc "Native macOS storage studio, Docker & local LLM pruner, and live system monitor"
  homepage "https://github.com/kevin123george/luster"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Luster.app"

  zap trash: [
    "~/Library/Application Support/Luster",
    "~/Library/Preferences/com.atelierastra.luster.plist",
  ]

  caveats <<~EOS
    Luster is ad-hoc signed without Apple notarization.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Luster.app
    Or install with:
      brew install --cask --no-quarantine kevin123george/tap/luster
  EOS
end
