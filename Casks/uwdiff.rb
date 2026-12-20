cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "3.1.0"
  sha256 arm:   "c8bde04d2679a2677720b6b082c799c782ceca675b9efa8e856b01fba99455be",
         intel: "bdb15038f1ff3aceea132fd8223b3d45242eb4f967e1c7da86c8089a785f39ec"

  url "https://github.com/amru195704/UwDiff/releases/download/v#{version}/UwDiff-#{version}-mac-#{arch}.dmg"
  name "UwDiff"
  desc "Compare two text, CSV or TSV files, or two folders, in any encoding, with the uvd command"
  homepage "https://github.com/amru195704/UwDiff"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "UwDiff.app"
  binary "#{appdir}/UwDiff.app/Contents/MacOS/uvd"
end
