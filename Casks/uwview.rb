cask "uwview" do
  arch arm: "arm64", intel: "x64"

  version "3.1.2"
  sha256 arm:   "0e28f3e2f557394558a5b0b8f19dd1d9da9991d43864866c80ee93b9a0ebda42",
         intel: "c5ae14e6f0e18ae60436ab99d40129c0c59fc845d28fa326c86476612d4b60e1"

  url "https://github.com/amru195704/UwView/releases/download/v#{version}/UwView-#{version}-mac-#{arch}.dmg"
  name "UwView"
  desc "Open and search huge text/log files, with the uvf command"
  homepage "https://github.com/amru195704/UwView"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "UwView.app"
  binary "#{appdir}/UwView.app/Contents/MacOS/uvf"
end
