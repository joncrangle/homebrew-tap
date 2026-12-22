cask "castoff" do
  version "0.2.1"
  sha256 "b198a4057e6c740db37844caada2aa86c5ffcb48991878e634551251a7eca91a"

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
