cask "astracode" do
  arch intel: "-x64"

  version "1.126.08224"
  sha256 arm:   "4602b6ae0eb5530ac7f2906bf7aa63d76665cefc4e2b2379e505473b64a1382a",
         intel: "17c8ca167647e115850baf6b90ac35f9ace0b8e98129b9cca927dc17a13be459"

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
