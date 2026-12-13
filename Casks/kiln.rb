cask "kiln" do
  version "1.0.0-beta.7"
  sha256 "5f0283e36402427a05d74cf1f1c2f772df25b49b23b5be81a253cdc60d188004"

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
