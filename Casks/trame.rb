cask "trame" do
  version "0.0.0"
  sha256 :no_check # replaced by bump-cask on the first release

  url "https://github.com/schneid-l/homebrew-tap/releases/download/trame-v#{version}/Trame-#{version}-universal.dmg"
  name "Trame"
  desc "Workspace platform"
  homepage "https://trame.schneid.dev/"

  livecheck do
    url :url
    regex(/^trame-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :ventura"

  app "Trame.app"

  zap trash: [
    "~/Library/Application Support/dev.schneid.trame",
    "~/Library/Caches/dev.schneid.trame",
    "~/Library/Preferences/dev.schneid.trame.plist",
    "~/Library/Saved Application State/dev.schneid.trame.savedState",
    "~/Library/WebKit/dev.schneid.trame",
  ]
end
