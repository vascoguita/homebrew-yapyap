cask "yapyap@beta" do
  version "1.1.0-beta.2"
  sha256 "fa1c50da4cab17099928949738d3e705ddc210aaf92f2f53486d1820412ff7bb"

  url "https://github.com/vascoguita/yapyap/releases/download/v#{version}/YapYap-#{version}-mac-universal.dmg"
  name "YapYap Beta"
  desc "Unofficial WhatsApp desktop app with an AI writing assistant"
  homepage "https://yapyap.guita.org/"

  livecheck do
    skip "Updated by the YapYap release workflow"
  end

  auto_updates true
  conflicts_with cask: "yapyap"
  depends_on macos: :ventura

  app "YapYap.app"

  zap trash: [
    "~/Library/Application Support/YapYap",
    "~/Library/Logs/YapYap",
    "~/Library/Preferences/org.guita.YapYap.plist",
    "~/Library/Saved Application State/org.guita.YapYap.savedState",
  ]
end
