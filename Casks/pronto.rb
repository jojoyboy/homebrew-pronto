cask "pronto" do
  version "1.0.8"
  sha256 "9c5b8d1b76990866606e970354f09506f75067d40fd2b463c216cfa085113f9d"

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
