cask "kiln" do
  version "1.0.0-beta.11"
  sha256 "2376c4dcea4343cf139e2d75d57dd90d4f069339e7f3a9455de7325fdb91a015"

  url "https://runwithkiln.com/api/v1/releases/download/v#{version}"
  name "Kiln"
  desc "Self-hosted macOS & Linux GitHub Actions runners on Apple Silicon with NVMe caches"
  homepage "https://runwithkiln.com"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Kiln.app"
  binary "#{appdir}/Kiln.app/Contents/MacOS/Kiln", target: "kiln"

  zap trash: [
    "~/Library/Application Support/Kiln",
    "~/Library/Caches/com.zukan.kiln",
    "~/Library/Preferences/com.zukan.kiln.plist",
  ]
end
