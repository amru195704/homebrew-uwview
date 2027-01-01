cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "3.1.3"
  sha256 arm:   "22c28ee759591454d6d04171b01dc34ef1f167db1f4db5b020d192d402cbb500",
         intel: "439431439995b526f280973cc649a6ae729eee142d99785a97eab97082aa6da4"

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
