cask "makeshot" do
  version "0.3.1"
  sha256 "91fe958854784305cd39a59ea17aa94eeab3ffb43a92f4ca40988456329be573"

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
