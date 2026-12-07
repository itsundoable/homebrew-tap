class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.2"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.2/undo-aarch64-apple-darwin.tar.gz"
      sha256 "d127e33d9575b79d309c16632fca0f95eae4a379d6bfc082f097db31c7a8a173"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.2/undo-x86_64-apple-darwin.tar.gz"
      sha256 "b173a82ea61c5319546ee94e0893266599547565a6f640dc081c3789977d193c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.2/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7b835171b55991bcd2d45ab7979af5e5036b7988ba89cd28597e00ddfdd996f"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.2/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e1dc0e9b190b7ac6c89e43d6cb61d4c2d0c0aba95342824160be88da8956a3c"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
