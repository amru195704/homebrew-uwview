cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "2.0.4"
  sha256 arm:   "cab15ab7c15099c608e7fb72d33248e3219efc88c3e4a6f4f06ebf62ee5ccd31",
         intel: "34b847faff326dac9534043a48aed2a9ac2696b1a713ac6907655d01f6372008"

  url "https://github.com/amru195704/UwDiff/releases/download/v#{version}/UwDiff-#{version}-mac-#{arch}.dmg"
  name "UwDiff"
  desc "Compare two files or folders in any format or encoding, with the uvd command"
  homepage "https://github.com/amru195704/UwDiff"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "UwDiff.app"
  binary "#{appdir}/UwDiff.app/Contents/MacOS/uvd"
end
