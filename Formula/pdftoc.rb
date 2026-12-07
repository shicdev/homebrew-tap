class Pdftoc < Formula
  desc "Batch-add hierarchical bookmarks (TOC) to PDF files"
  homepage "https://github.com/shicdev/pdftoc"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/shicdev/pdftoc/releases/download/v1.0.0/pdftoc-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c83dd8a6d599fdbf4ac20c19731ffd27f2ac84c4227023134ea620c3f3f0c66"
    end
  end

  def install
    bin.install "pdftoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdftoc --version")
  end
end
