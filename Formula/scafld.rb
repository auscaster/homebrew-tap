class Scafld < Formula
  desc "Deterministic protocol for multi-phase agent work"
  homepage "https://auscaster.com/scafld"
  version "2.5.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.15/scafld_2.5.15_darwin_arm64"
      sha256 "e723d7a4980713c11854e8ebb681354481eb27dffc31e80e72aa3562b866f474"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.15/scafld_2.5.15_darwin_amd64"
      sha256 "3fbc70980e06bd2b95077321563c9d09177d0e23e105458aef7fd1891e68c6cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/auscaster/scafld/releases/download/v2.5.15/scafld_2.5.15_linux_arm64"
      sha256 "70c550cac97ee7024de2b7e16a92938a29346ba1fd433a1f359faea66549f88e"
    else
      url "https://github.com/auscaster/scafld/releases/download/v2.5.15/scafld_2.5.15_linux_amd64"
      sha256 "87deec2b68399772384269c660dabbfd1eca17f5917b533dbd8b766068608526"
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
