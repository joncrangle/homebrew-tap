cask "castoff" do
  version "0.2.2"
  sha256 "c68110ecae1533892518000725aafdc36ea2ea68fa9cbe2cbf55edbc1ea50928"

  url "https://github.com/joncrangle/castoff/releases/download/v#{version}/Castoff-#{version}.app.zip"
  name "Castoff"
  desc "Copy downloaded Apple Podcasts episodes to an external drive"
  homepage "https://github.com/joncrangle/castoff"

  depends_on macos: :monterey

  app "Castoff.app"

  # Castoff is signed ad hoc, not notarized: clear the quarantine flag so it opens.
  # Homebrew sets the flag; mise's brew-cask manager never does, hence must_succeed.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Castoff.app"],
        must_succeed: false
  end
end
