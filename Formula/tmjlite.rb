# Gerado por scripts/render-homebrew-formula.py a partir de
# scripts/homebrew/tmjlite.rb.in (repo TMJPlatform) — não edite no tap.
class Tmjlite < Formula
  desc "Embedded SQL database with git-style branches of data (CLI)"
  homepage "https://tmjlite.com.br"
  version "0.7.2"
  # Binário proprietário da TMJ Sistemas (uso e redistribuição sem modificação).
  license :cannot_represent

  on_macos do
    url "https://github.com/TMJacometti/tmjlite/releases/download/v0.7.2/tmjlite-cli-macos-arm64-0.7.2.tar.gz"
    sha256 "cdef7991173ade7b1822a36d0e0a478caa1cb593242179dcb8f04706c39a912f"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/TMJacometti/tmjlite/releases/download/v0.7.2/tmjlite-cli-linux-x64-0.7.2.tar.gz"
    sha256 "31532873bd31ceead575788dcde3712a41427c71c6679699bc77cd475dbd71de"

    depends_on arch: :x86_64
  end

  def install
    # O .tar.gz tem uma pasta só (tmjlite-cli-<plataforma>/); o Homebrew já
    # entra nela. Binário pré-compilado: no macOS, assinado com Developer ID
    # e notarizado.
    bin.install "tmjlite"
    doc.install "QUICKSTART.txt" if File.exist?("QUICKSTART.txt")
  end

  test do
    assert_match "tmjlite #{version}", shell_output("#{bin}/tmjlite --version")
  end
end
