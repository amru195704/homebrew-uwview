cask "uwview" do
  arch arm: "arm64", intel: "x64"

  version "3.1.1"
  sha256 arm:   "1fe8c7f690de8f2c6d147511be99ccb9d4b35d80ce5cdcd589ebf114bf221972",
         intel: "ae69f51c467c4211e50e4e99876eacd56e5810a5ebc3c1acb65633461be0c230"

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
