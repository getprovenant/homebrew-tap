class Provenant < Formula
  desc "Fast Rust code scanner for licenses, copyrights, and package provenance"
  homepage "https://github.com/getprovenant/provenant"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.20/provenant-macos-aarch64.tar.gz"
      sha256 "a624bfa8d67f14b05244c3359cb3e0167f99082be32969ffa5f00298941e506b"
    end
    on_intel do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.20/provenant-macos-x86_64.tar.gz"
      sha256 "d24202b5c23997c53b4c50f29f7acafa8d2310fd01c12625a09a317e9fb6d8e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.20/provenant-linux-aarch64.tar.gz"
      sha256 "cb1e522dacf65c300adf1e19e76ee90125707686c4bbed6e5638cf566e146ad1"
    end
    on_intel do
      url "https://github.com/getprovenant/provenant/releases/download/v1.0.20/provenant-linux-x86_64.tar.gz"
      sha256 "eb2ec434904c1103441a32e711520eb131d6fda63da9fa144a587f1e88f61e18"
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
