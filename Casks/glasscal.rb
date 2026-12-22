cask "glasscal" do
  version "0.1.1"
  sha256 "863c9b880b450e06e5bd984ac763bbaf655f48b6c20f52960d112b64caefc208"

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
