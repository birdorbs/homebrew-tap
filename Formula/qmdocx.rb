class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.2/quillmark-docx-cli-aarch64-apple-darwin-v1.0.2.tar.gz"
      sha256 "6130001feceb6fed9ca6a72b6f59dd16424af1d7744f9ce13e490276730d0ea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.2/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.2.tar.gz"
      sha256 "8d3d03de6d3990c4c2f4050dcc11628d3eaedb3e63236234cdd7e6b30729ae19"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.2/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.2.tar.gz"
      sha256 "f17f47fd9cc162f942280ca2c9c6a1142b135c14079ca68a5ca0b24104161aeb"
    end
  end

  def install
    bin.install "qmdocx"
  end

  test do
    (testpath/"t.typ").write("= Hello\n")
    system bin/"qmdocx", "t.typ", "--ignore-system-fonts"
    assert_path_exists testpath/"t.docx"
  end
end
