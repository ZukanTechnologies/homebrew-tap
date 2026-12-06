cask "kiln" do
  version "1.0.0-beta.5"
  sha256 "f85e8a0b0dc5bef8376bcb9dfbebf3b0bb0ae1b0f5cd0327dc29401414799bba"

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
