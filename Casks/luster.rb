cask "luster" do
  version "3.1.3"
  sha256 "5578f8927366094c54c36e2851b2f70ce7b076cbbd97cd76460d32dff6f220e0"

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
