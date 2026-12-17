cask "openducktor" do
  arch arm: "arm64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "91d0b0ee40fab52e4ffaa538636bd0f986a9d404326d57db0785fb6e4dc9f86b",
         intel: "70401ebe8167d27d5653549c88e5ed5978879cbb976e21c922ffb60d6241072f"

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
