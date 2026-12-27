class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.2/quillmark-docx-cli-aarch64-apple-darwin-v1.2.2.tar.gz"
      sha256 "cabbe2b1ced8d64b3360189cba37f27eef6b36259914585ef527318a97604895"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.2/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.2.2.tar.gz"
      sha256 "37a1e254e6065fbd577672db27c7da23c83ca3398795e218a9a3dfcda021af41"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.2.2/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.2.2.tar.gz"
      sha256 "4cb6f790a68aba8268eeb2add38b8e65b06b1a87921b41859cfecba938b45b25"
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
