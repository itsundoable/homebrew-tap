class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.1"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-aarch64-apple-darwin.tar.gz"
      sha256 "7f5bfd856704bd54d3bfb4d6fa48bd7f2060ca50b832274ae372e29fd5fce526"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-x86_64-apple-darwin.tar.gz"
      sha256 "edfa71850108262d8a73e790d22464d6ab2c5be78dc0b9bd34c2541f5589ad39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe7a047bde0d73cbf83592efaa11b8f6af98e815823c7e23666eb324f5b0b9cb"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e5f1c3ed985440f5e81d21a80fd97f86b513cb7879fe263826631b7c4da9102"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
