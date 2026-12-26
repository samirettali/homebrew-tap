cask "sottomano" do
  version "0.5.1"
  sha256 "f0b9bcd948b083e545b0acddb50735b284204f06c0903b7ba9ecaa9c51f8411b"

  url "https://github.com/samirettali/sottomano/releases/download/v#{version}/Sottomano-#{version}.dmg"
  name "Sottomano"
  desc "Launcher driven by one leader key"
  homepage "https://github.com/samirettali/sottomano"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The DMG carries an arm64-only binary while LSMinimumSystemVersion still
  # allows macOS versions that ran on Intel; without this an Intel user installs
  # an app that cannot launch.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sottomano.app"

  # The bindings and the clipboard history, which are the only things it writes.
  # The Accessibility grant is TCC's and casks have no primitive to withdraw one.
  zap trash: [
    "~/.cache/sottomano",
    "~/.config/sottomano",
  ]
end
