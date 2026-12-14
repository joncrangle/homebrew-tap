cask "castoff" do
  version "0.2.0"
  sha256 "15d574dfe511c6f008470f9c6d5ae591312700a5739c51abbef8435ffc5b06e1"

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
