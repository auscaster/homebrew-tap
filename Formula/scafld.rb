class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.14/scafld_2.5.14_darwin_arm64"
      sha256 "9092f40713809a0939f66c3974ff36ae93127e514f7f8ca2c9a955df33fc64e9"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.14/scafld_2.5.14_darwin_amd64"
      sha256 "4839f4e83e48bba5760c5c30ee1de21dad708df781f9b0cf615ec16d9eca0164"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.14/scafld_2.5.14_linux_arm64"
      sha256 "2dee614db86d22df07bd49eec792722fd0237aeef02e4adffdde14ba9b3cc993"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.14/scafld_2.5.14_linux_amd64"
      sha256 "499c21a67262a357ec10daf224280df6314bde3e953dd262036e33b99cfb51a2"
    end
  end

  def install
    bin.install Dir["scafld_*"].first => "scafld"
    chmod 0755, bin/"scafld"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scafld --version")
  end
end
