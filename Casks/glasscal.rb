cask "glasscal" do
  version "0.1.2"
  sha256 "e7a7794dfb5234f9f3e28f8e3e0af16f13d61a1cbf3e4488b4e3018d2cff2275"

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
