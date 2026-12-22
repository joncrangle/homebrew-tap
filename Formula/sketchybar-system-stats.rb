class SketchybarSystemStats < Formula
  desc "Simple system stats event provider for SketchyBar"
  homepage "https://github.com/joncrangle/sketchybar-system-stats"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/joncrangle/sketchybar-system-stats/releases/download/0.11.0/stats_provider-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "d7698b3c4c7a95f2ac458cda47fd80f54d377b51d1c4f153351732592a1bc9a3"
    else
      url "https://github.com/joncrangle/sketchybar-system-stats/releases/download/0.11.0/stats_provider-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "9248cd2df196bf1455c6006d33a1881f7a36eb1ac86efd9ca351cbc281bbd40a"
    end
  end

  def install
    bin.install "stats_provider"
  end

  test do
    system "#{bin}/stats_provider", "--version"
  end
end
