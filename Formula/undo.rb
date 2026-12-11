class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.dev"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.3.0/undo-aarch64-apple-darwin.tar.gz"
      sha256 "afdfe35b803563fd1da56405be1d4114ddc52d79ae1ed8a038e2697b05563011"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.3.0/undo-x86_64-apple-darwin.tar.gz"
      sha256 "bdacd6e83f6f5e812533c9a424725d45eb2d09d8cb7a59ef883021654edb7e1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.3.0/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "711f34d98265a9aa7a374bfb236ef4c17c29fe8613f87d8b8164f7bc1e61495d"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.3.0/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3c2059b2a625834dc989a6eca33222dc180a0cdbb6410e169d56924e6386664"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
