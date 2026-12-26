class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.1/quillmark-docx-cli-aarch64-apple-darwin-v1.2.1.tar.gz"
      sha256 "0531c0e095b5a0c117926aeab30be0fdd1a12563b4af18caf02cc865cd985077"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.1/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.2.1.tar.gz"
      sha256 "ffc8b551426ff08d13b9fb52fb9b215035bfc9d322fa88572135b7936033a5a0"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.1/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.2.1.tar.gz"
      sha256 "e5a66d1ea0d9a9bae98de76398956ec0160a8e62d8234a418df363093aa8e67f"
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
