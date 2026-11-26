cask "openducktor" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "ae035955c4ffa171a44bfb4653ec2f553168b6cbe96330d472125a8335f83643",
         intel: "48b9b9645893f7efa35bf7f75058f7866835914d40edeebdcceab593ae72df2b"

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
