cask "luster" do
  version "3.1.0"
  sha256 "f2a9f12e89297bdcce5f2777647c747254da95925cc85ab0637e216235076ce4"

  url "https://github.com/kevin123george/luster/releases/download/v#{version}/Luster-#{version}.dmg"
  name "Luster"
  desc "Native macOS storage studio, Docker & local LLM pruner, active ports & live monitor"
  homepage "https://kevin123george.github.io/luster/"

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
