class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.5/quillmark-docx-cli-aarch64-apple-darwin-v1.0.5.tar.gz"
      sha256 "6f6adf3cad717ba6c1b0af1e505e4d1c6b9a296983161ed94aa2ea8e9593a05b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.5/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.5.tar.gz"
      sha256 "1e2eeea44b65988597b3209a6471f6b86516810ae4ca0c6ae5be57214acabc88"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.5/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.5.tar.gz"
      sha256 "e264efe0a2a855f628ab11540d5549637acd374ee10b310333fb3a08139b09a9"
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
