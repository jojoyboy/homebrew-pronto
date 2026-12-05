cask "pronto" do
  version "1.0.5"
  sha256 "131e42bafec2fe5f5057f83fe4790d14033bd6fd4bb76534934e31f51653475c"

  url "https://github.com/jojoyboy/Pronto/releases/download/v#{version}/Pronto-macOS.zip"
  name "Pronto"
  desc "Fast, natural-language calendar and reminders in your menu bar"
  homepage "https://github.com/jojoyboy/Pronto"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Pronto.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pronto.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.jojoyboy.Pronto.plist",
    "~/Library/Saved Application State/com.jojoyboy.Pronto.savedState",
  ]
end
