cask "sottomano" do
  version "0.4.3"
  sha256 "152ce1efd99b3561ae885da3fdb5919b7fa33f148801de82a22be23d1c19b46c"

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
