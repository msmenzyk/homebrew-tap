cask "makeshot" do
  version "0.1.2"
  sha256 "087e21f04e46c6d5f29e47e2583a8fe9deedb2bdc8ca7a045d0b6c0598ba54ff"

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
