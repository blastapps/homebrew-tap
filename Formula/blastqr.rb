class Blastqr < Formula
  desc "Send files to the blastQR app as QR codes shown in the terminal"
  homepage "https://codeberg.org/blast/blastqr"
  version "3.3.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.3/blastqr-cli-v3.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "a8c7f638eb8a8ea30fc8adcc7d466ba5943dc24be086c593f81fc8409e7ac8dd"
    end
    on_intel do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.3/blastqr-cli-v3.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "3ca18c5bc149911236fd2b5bf5690f63d05902e0d844d873b103f19270da932c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.3/blastqr-cli-v3.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ae99a00bfbfe921074a5f07e5670d1b8b63a93cc551cc6ebd06650651da0a4e"
    end
    on_intel do
      url "https://github.com/blastapps/blastqr/releases/download/v3.3.3/blastqr-cli-v3.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d81ffab63cb238fe2e49ee78426c033178390a0d9c20ff37261aad70e4c1708c"
    end
  end

  def install
    bin.install "blastqr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blastqr --version")
  end
end
