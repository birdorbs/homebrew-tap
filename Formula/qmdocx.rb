class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.1.0/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.1.0.tar.gz"
      sha256 "1a08a2baf42523bcdab733f8d89a3e233c653d86697cff48d0c71de8583c9092"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.1.0/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.1.0.tar.gz"
      sha256 "ee8a53d5ab138fb4a073ffb3d6519b8987feb0dd72c69664a05ebf2aaf6b6b6c"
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
