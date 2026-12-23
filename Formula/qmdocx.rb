class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.0/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.2.0.tar.gz"
      sha256 "f71d4cc13bd57bb2239bf037b2188910c36fd95b8f9d57c760428ae273201319"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.0/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.2.0.tar.gz"
      sha256 "cde09eb70a8e08b947e6d8e5aa6c4abfbacf3f885fbc8302d615c5f768e99155"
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
