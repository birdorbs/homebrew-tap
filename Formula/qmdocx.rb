class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.3/quillmark-docx-cli-aarch64-apple-darwin-v1.2.3.tar.gz"
      sha256 "ba9a0a76be3f734c17392dbd7fb050fb9617f0cb86fb92a74811af95e8021d1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.3/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.2.3.tar.gz"
      sha256 "ca198c61516956576993c0d35e424bfc8a53bf7be840788c583a6c635ba369a3"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.3/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.2.3.tar.gz"
      sha256 "dedd30776590e2849b5bea30a95945eb53f5da3e37351a64c0b2dfbb3e01946f"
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
