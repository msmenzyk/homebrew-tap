cask "makeshot" do
  version "0.3.0"
  sha256 "56755c07d8961f6f67ac51cf4fb0f9574929a03c416886ea968668dc4d61bdbc"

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
