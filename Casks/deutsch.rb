cask "deutsch" do
  version "0.2.2"
  sha256 "929181852b3cf5c29444a03930489842101c77b994d48a07d46ca36a97ed7f98"

  url "https://github.com/atelier-astra/deutsch/releases/download/v#{version}/Deutsch-#{version}.dmg"
  name "Deutsch"
  desc "Native macOS German A1–A2 study companion"
  homepage "https://github.com/atelier-astra/deutsch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Deutsch.app"

  caveats <<~EOS
    Deutsch is ad-hoc signed without Apple notarization.
    If macOS Gatekeeper blocks the first launch, clear quarantine once:
      xattr -cr /Applications/Deutsch.app
  EOS
end
