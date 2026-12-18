class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.3/quillmark-docx-cli-aarch64-apple-darwin-v1.0.3.tar.gz"
      sha256 "68083513f1dbb966b50d0a6ee7be7b537f05a2517dfcb7bb604653ec58621a5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.3/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.3.tar.gz"
      sha256 "2378a65c45518ad666f9061c3aeafeeb5d656bfab08f32f60e1dbafe01bedee1"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.3/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.3.tar.gz"
      sha256 "776f91599c967ac9f45a33761ef3d925335a564d8e0552b0f8dd4c691ee6738c"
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
