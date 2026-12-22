# Gerado por scripts/render-homebrew-formula.py a partir de
# scripts/homebrew/tmjlite.rb.in (repo TMJPlatform) — não edite no tap.
class Tmjlite < Formula
  desc "Embedded SQL database with git-style branches of data (CLI)"
  homepage "https://tmjlite.com.br"
  version "0.7.0"
  # Binário proprietário da TMJ Sistemas (uso e redistribuição sem modificação).
  license :cannot_represent

  on_macos do
    url "https://github.com/TMJacometti/tmjlite/releases/download/v0.7.0/tmjlite-cli-macos-arm64-0.7.0.tar.gz"
    sha256 "2b1e2bdfaa6fb05702a75cd300ae6b784b50b329b2dfb82d322366fe36349b50"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/TMJacometti/tmjlite/releases/download/v0.7.0/tmjlite-cli-linux-x64-0.7.0.tar.gz"
    sha256 "01ea34f1ecf9ef2433feda0ef8e860826a5a21168b0199e491a649e81ab2b0e6"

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
