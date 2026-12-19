class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.4/quillmark-docx-cli-aarch64-apple-darwin-v1.0.4.tar.gz"
      sha256 "4fb1cde6f8a0b4f9e94b64cf0703404c07558d1eeaff6ab7ffeac266a3c40f46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.4/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.4.tar.gz"
      sha256 "76c297cbce251d3de6d03d7103ca7f5cce60bf7adba7f7b5d99c94cc995391e2"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.4/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.4.tar.gz"
      sha256 "f170ed946add2d2ed65c2e399d7a666d8a3bd54461a139f66c7bdd28ac2211f8"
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
