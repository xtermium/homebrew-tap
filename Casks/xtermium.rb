cask "xtermium" do
  version "0.11.0"
  sha256 "993811ddb1030e181bb9ffba21896b0def74705e9481dd23fbfd6ab610e5e8b4"

  url "https://github.com/xtermium/xtermium/releases/download/v#{version}/xtermium_#{version}_universal.dmg"
  name "xtermium"
  desc "Terminal and session manager for humans and agents"
  homepage "https://xtermium.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "xtermium@nightly"

  app "xtermium.app"
  binary "#{appdir}/xtermium.app/Contents/MacOS/xtermium"

  zap trash: [
    "~/.xtermium",
    "~/Library/Application Support/com.xtermium.desktop",
    "~/Library/Application Support/xtermium",
    "~/Library/Caches/com.xtermium.desktop",
    "~/Library/HTTPStorages/com.xtermium.desktop",
    "~/Library/LaunchAgents/xtermium.plist",
    "~/Library/Preferences/com.xtermium.desktop.plist",
    "~/Library/Saved Application State/com.xtermium.desktop.savedState",
    "~/Library/WebKit/com.xtermium.desktop",
  ]

  caveats <<~EOS
    xtermium keeps sessions, keys and settings in ~/.xtermium (or $XTERMIUM_HOME).
    `brew uninstall --zap` deletes ~/.xtermium; back it up first (Settings > Import and export).
  EOS
end
