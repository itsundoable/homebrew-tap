class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.1/undo-aarch64-apple-darwin.tar.gz"
      sha256 "a82cfb05fc0b5190cf09508b035177723cca014ed32b2189f66694dd59698171"
    end
    on_intel do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.1/undo-x86_64-apple-darwin.tar.gz"
      sha256 "b5d739d5fb4f1886f847a13e9d98243651522d94c69f2c8d077b5a949acf5ff5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.1/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0dfd3199d23be8e81c4d29d61ff2d9737b9732e85581b15d30eb2bde581e9c8"
    end
    on_intel do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.1/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9252d66332b51ca5125c882acbdb9723a02a917a9d8acc46d151117ffc06b4fe"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
