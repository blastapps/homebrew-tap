class Blastqr < Formula
  desc "Send files to the blastQR app as QR codes shown in the terminal"
  homepage "https://codeberg.org/blast/blastqr"
  version "3.3.4"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.4/blastqr-cli-v3.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "988ff65f2ff02a3992ea0a7b79768847ebbbf2c878082f2791bcdc8ac0771505"
    end
    on_intel do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.4/blastqr-cli-v3.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "e9d44a797489d75262b1b795df33dd06ec56f1f296d8a816bca19e03767f2f25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.4/blastqr-cli-v3.3.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1db683fc8b7dac60f7e3a30d628863087c7d40f6aff3e78a27f45e29fb17d854"
    end
    on_intel do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.4/blastqr-cli-v3.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a9868c04a424c9b71cfd5735ab95f7905e1a1f40a1cbed92e9195821cd8bc12"
    end
  end

  def install
    bin.install "blastqr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blastqr --version")
  end
end
