class Qmdocx < Formula
  desc "Typst to Word: a Typst file as a .docx that Word edits as its own"
  homepage "https://github.com/birdorbs/quillmark/tree/main/crates/quillmark-docx-cli"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.0/quillmark-docx-cli-aarch64-apple-darwin-v1.0.0.tar.gz"
      sha256 "db0202020c55cbd80338b06e50b6c953bc97dc19da646dcdb0daa75739b35187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.0/quillmark-docx-cli-aarch64-unknown-linux-musl-v1.0.0.tar.gz"
      sha256 "c8f9ef81d8040e034e24db55cc04853eb56388f4c2005c3e44526841fd9c43cc"
    end
    on_intel do
      url "https://github.com/birdorbs/quillmark/releases/download/quillmark-docx-v1.0.0/quillmark-docx-cli-x86_64-unknown-linux-musl-v1.0.0.tar.gz"
      sha256 "fd5b1f571db41daded6cdd02075c29f25ce306b00cb26c22194f5d3261343e28"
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
