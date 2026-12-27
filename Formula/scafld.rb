class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.18/scafld_2.5.18_darwin_arm64"
      sha256 "ff58c4445027562e0c0addd1e0d660e51aa994d9f62b03a840580db943c6be0d"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.18/scafld_2.5.18_darwin_amd64"
      sha256 "a9baabbfa271aca17d39f94023fb190fc4bf71598ba39c2f4c61d9c89a0ea495"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.18/scafld_2.5.18_linux_arm64"
      sha256 "3193cd3a25061adf6e940d6c7449d96fe21292a0ccf05ad875880ce88e3a9371"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.18/scafld_2.5.18_linux_amd64"
      sha256 "580665f24aab662f88476073c51eb5cbb491e3b3d3a9f69e46689c9eb5a7c0e4"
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
