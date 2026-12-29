cask "pomo" do
  version "0.1.0"
  sha256 "01237092f03cf32b45d8864bca7778dce4bdf51191189dd4113eb07aa356edd7"

  url "https://github.com/pmbrull/pomo/archive/refs/tags/v#{version}.tar.gz"
  name "pomo"
  desc "Menu bar study timer that keeps every other app out of the way"
  homepage "https://github.com/pmbrull/pomo"

  depends_on macos: :sequoia

  app "pomo-#{version}/pomo.app"
  installer script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/pomo-#{version}/scripts/brew-build.sh"],
  }

  uninstall quit: "io.umamidata.pomo"

  zap launchctl: "io.umamidata.pomo",
      trash:     "~/Library/Preferences/io.umamidata.pomo.plist"

  caveats <<~EOS
    Open pomo once, and its clock appears in the menu bar:
      open -a pomo
  EOS
end
