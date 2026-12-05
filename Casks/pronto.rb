cask "pronto" do
  version "1.0.1"
  sha256 "c26a1b95f348208192587bba1bbf0744dca884d16e127bbe371779821229ce17"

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
