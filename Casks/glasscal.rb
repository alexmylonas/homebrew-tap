cask "glasscal" do
  version "0.1.0"
  sha256 "e0e990feac812719af7d80e766d532e19c4febbd76b46223dd410f6790a07186"

  url "https://github.com/alexmylonas/glass-cal/releases/download/v#{version}/GlassCal-macos-universal.zip"
  name "GlassCal"
  desc "Minimal native macOS menu-bar calendar with Liquid Glass"
  homepage "https://github.com/alexmylonas/glass-cal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "GlassCal.app"

  uninstall quit: "com.alexmylonas.glasscal"

  zap trash: "~/Library/Application Support/glasscal"
end
