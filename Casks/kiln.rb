cask "kiln" do
  version "1.0.0-beta.6"
  sha256 "def0ba609f9a31cb73394ddb23bcc452336ed27f2ca3b149f8503872ba8a6f18"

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
