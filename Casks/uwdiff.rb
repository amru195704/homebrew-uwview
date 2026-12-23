cask "uwdiff" do
  arch arm: "arm64", intel: "x64"

  version "3.1.1"
  sha256 arm:   "7da6317bf99acfda5a2ca14efa78eadabf977ef6ea199e10f646f8e1d90c16b3",
         intel: "1d7bb5fcf46d289e12d5cafc886b9d58c07a89c38da721a39903a243bcac5d48"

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
