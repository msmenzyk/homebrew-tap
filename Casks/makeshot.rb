cask "makeshot" do
  version "0.2.0"
  sha256 "fe6ddf5ff333a138d1b18714258ff026c2e2ef187d5a6eebbb1a68b8591c43a9"

  url "https://github.com/msmenzyk/makeshot/releases/download/v#{version}/MakeShot.dmg"
  name "MakeShot"
  desc "Screenshot tool: capture, annotate, pin and OCR"
  homepage "https://mtl.dev/makeshot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MakeShot.app"

  zap trash: [
    "~/Library/Application Support/MakeShot",
    "~/Library/Preferences/dev.mtl.makeshot.plist",
  ]
end
