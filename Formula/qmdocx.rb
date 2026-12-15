class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.1/quillmark-docx-cli-aarch64-apple-darwin-v1.0.1.tar.gz"
      sha256 "cdadd67561c4f708c519d897414c668c463cf6eec1d72bbb7e7f7585a3c375c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.1/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.1.tar.gz"
      sha256 "45513784d9302f376d38932bdd83cd0237d937b45634c1cadd44be0a2de19849"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.1/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.1.tar.gz"
      sha256 "8abc05d40b827bf14e71e7f7df0dd63add9df6e388d4e8e29aa9f6cc23656a47"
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
