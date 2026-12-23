cask "kiln" do
  version "1.0.0-beta.9"
  sha256 "de3727460b3ce47467480b1630017f09a8583df1af0dde1d57f9eae0e5a3aaaf"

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
