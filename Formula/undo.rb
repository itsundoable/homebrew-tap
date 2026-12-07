class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.4"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.4/undo-aarch64-apple-darwin.tar.gz"
      sha256 "bdfbf2ac2bcc082f7dd53b9ef5c5c4059f6e467593965b42bc86db0ee71a2b43"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.4/undo-x86_64-apple-darwin.tar.gz"
      sha256 "8bac2c16233ef6c7792d946df7c35977dc6da521c581acc74af1c4d1af83de69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.4/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4f8276bd5ed2fdadddbd83e8193f69ef2b7b41a9c9c438b638e66826f14de1b"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.4/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20ac021e1511337be1c470ae662cc8cae1651e63a9f91a547d24174ea9c30002"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
