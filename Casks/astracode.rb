cask "astracode" do
  arch intel: "-x64"

  version "1.126.08466"
  sha256 arm:   "a960ef2ebe141c5de492f093bf2641f716f3f918a1c19f417849bc769d571c84",
         intel: "c8b37603331dc3ec35621fb97eac9d11965af08d7453cf6a2c791286d632d605"

  url "https://astracode.io/downloads/AstraCode-darwin#{arch}.zip"
  name "AstraCode"
  desc "AI code editor"
  homepage "https://astracode.io/"

  livecheck do
    url "https://astracode.io/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "AstraCode.app"

  zap trash: [
    "~/.astracode",
    "~/Library/Application Support/AstraCode",
    "~/Library/Caches/io.astracode.app",
    "~/Library/Caches/io.astracode.app.ShipIt",
    "~/Library/HTTPStorages/io.astracode.app",
    "~/Library/Preferences/io.astracode.app.plist",
    "~/Library/Saved Application State/io.astracode.app.savedState",
  ]
end
