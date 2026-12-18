cask "luster" do
  version "3.1.1"
  sha256 "d1eac2fd55ce096cd4904c3f30dd9c87e66a8f240431f8e94333925d79e6fa25"

  url "https://github.com/atelier-astra/luster/releases/download/v#{version}/Luster-#{version}.dmg"
  name "Luster"
  desc "Native macOS storage studio, Docker/Podman & LLM pruner, active ports & monitor"
  homepage "https://atelier-astra.github.io/luster/"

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
    If macOS Gatekeeper blocks the first launch, clear quarantine once:
      xattr -cr /Applications/Luster.app
  EOS
end
