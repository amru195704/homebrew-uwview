cask "uwview" do
  arch arm: "arm64", intel: "x64"

  version "3.1.3"
  sha256 arm:   "5a31e4dffdf3fd7c70432a6b6a62c7bdbc303163059bd0a00d2cc13a325aaffa",
         intel: "9edafe72be4ae8d1a9ce6c768e4f4ebd883d8767173f42a0b78b606cb6cb45b2"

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
