cask "openducktor" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "a7157fa0300b9fb54c8c6138b623ed57503097744e5d7e6523cfb27a34f9f720",
         intel: "06ef188aac90a93167e772cb7fd67f9443877c874fd33036f50c955b87c4ffc6"

  url "https://github.com/Maxsky5/openducktor/releases/download/v#{version}/OpenDucktor-#{version}-mac-#{arch}.dmg"
  name "OpenDucktor"
  desc "Task-first agentic development environment"
  homepage "https://github.com/Maxsky5/openducktor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "OpenDucktor.app"

  zap trash: [
    "~/.openducktor",
    "~/Library/Preferences/com.openducktor.app.plist",
    "~/Library/Saved Application State/com.openducktor.app.savedState",
  ]
end
