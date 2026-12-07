class Provenant < Formula
  desc "Fast Rust code scanner for licenses, copyrights, and package provenance"
  homepage "https://github.com/getprovenant/provenant"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.19/provenant-macos-aarch64.tar.gz"
      sha256 "feb6e2f5b58d75b630739455ca3aa8c2899918d5ba97c777b81181681ef0513a"
    end
    on_intel do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.19/provenant-macos-x86_64.tar.gz"
      sha256 "7e27d737b89ac57b8d163b5e19d2d4c6d47fbe67da2bd8ee0929475536245113"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.19/provenant-linux-aarch64.tar.gz"
      sha256 "0777062cae05ba547a680d69981aac361c5bb14c8f41eedbfe58f085decd4e25"
    end
    on_intel do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.19/provenant-linux-x86_64.tar.gz"
      sha256 "7ff0fffe1d3560be33856c13fba9286b8a2fdaf70b56761b0b3a69cc1edcba6d"
    end
  end

  def install
    bin.install "provenant"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/provenant --version")
  end
end
