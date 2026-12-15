class Staywoke < Formula
  desc "Keep your Mac awake only while AI agents are working"
  homepage "https://github.com/rjmorales13/staywoke"
  version "1.0.8"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/rjmorales13/staywoke/releases/download/v1.0.8/staywoke-v1.0.8-arm64.tar.gz"
    sha256 "69eceac31879645874cbc4ec7fcd897d8927e110d05f7ef88ce09b7091cc941d"
  end

  on_intel do
    url "https://github.com/rjmorales13/staywoke/releases/download/v1.0.8/staywoke-v1.0.8-x86_64.tar.gz"
    sha256 "7431d09278c4dd7464f40ce4fc08063e82dbac607b15ae76eceb04e3f5e30128"
  end

  def install
    bin.install "staywoke", "com.rjmorales.6ix9ine.daemon", "com.rjmorales.6ix9ine.helper"
    prefix.install "com.rjmorales.6ix9ine.helper.plist"
    man1.install "man/staywoke.1"
  end

  def caveats
    <<~EOS
      Finish installation or an upgrade from 6ix9ine with:

        staywoke setup-privileged-helper
        staywoke daemon-restart
        staywoke install-hooks --all

      Open the dashboard with staywoke or staywoke dashboard.
    EOS
  end

  test do
    assert_match "Stay Woke v#{version}", shell_output("#{bin}/staywoke --version")
    assert_match "usage: staywoke dashboard", shell_output("#{bin}/staywoke dashboard --help")
    refute_path_exists bin/"6ix9ine"
    refute_path_exists bin/"t69"
  end
end
