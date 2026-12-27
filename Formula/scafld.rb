class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.17/scafld_2.5.17_darwin_arm64"
      sha256 "943d9eb700f2db922b7f259b9808720b544bf9c12f9d3d094c2cc1e21f4f9a57"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.17/scafld_2.5.17_darwin_amd64"
      sha256 "82cb83a8f047d0846d8c017ca4d3cef5a318a28b3d845b9d3b54b1be17a14e57"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.17/scafld_2.5.17_linux_arm64"
      sha256 "a921d73d5ed2fe646cccf586cf60410f92c615bcffa676d34ae0dbb3aa85e4b2"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.17/scafld_2.5.17_linux_amd64"
      sha256 "bc576aa6ca9f52bd8c823800a392a4fd3bbd8105167ad55b2e0f718473f33a9d"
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
