cask "sottovoce" do
  version "0.5.0"
  sha256 "6ba71a61aedd900e025255db4587504fc1e025b1310183365176905794b6129b"

  url "https://github.com/samirettali/sottovoce/releases/download/v#{version}/Sottovoce-#{version}.dmg"
  name "Sottovoce"
  desc "Minimal menu bar dictation"
  homepage "https://github.com/samirettali/sottovoce"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The DMG carries an arm64-only binary, and the on-device transcription runs
  # on the Neural Engine, which Intel Macs don't have. Without this an Intel
  # user installs it and gets an app that simply won't launch.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sottovoce.app"

  # The preferences and the saved dictations. The Parakeet models under
  # ~/Library/Application Support/FluidAudio are deliberately left alone: that
  # cache is shared with every other FluidAudio app (Hex, Spokenly, Voice Ink),
  # so zapping it would delete ~620 MB belonging to something else. The API keys
  # and the key of the dictations live in the Keychain and casks have no
  # primitive to remove them.
  # Both bundle ids: 0.1.0 shipped as dev.samir.sottovoce before the switch to
  # the domain-backed com.samirettali.sottovoce.
  zap trash: [
    "~/Library/Application Support/Sottovoce",
    "~/Library/Preferences/com.samirettali.sottovoce.plist",
    "~/Library/Preferences/dev.samir.sottovoce.plist",
  ]
end
