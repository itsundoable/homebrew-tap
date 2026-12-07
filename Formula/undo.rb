# Template. The release workflow fills in the version and checksums and pushes it to
# itsundoable/homebrew-tap as Formula/undo.rb.
class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.0/undo-aarch64-apple-darwin.tar.gz"
      sha256 "9d114dbf93635a29b422875a13cb3f2f2db6e4cf231c8303f66acf5051d0987a"
    end
    on_intel do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.0/undo-x86_64-apple-darwin.tar.gz"
      sha256 "bc61fe6b2f00f1043613280587bac606d670b79abfce13ab91a9b087960021e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.0/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd162270628ccd0f2285f0242fc5e431e98e8897e88cb87b45b0d95ad5a3e2bf"
    end
    on_intel do
      url "https://github.com/itsundoable/cli/releases/download/v0.1.0/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d3d520cd48a5e1ad5e87aceb561c2f211f4e01d4304df4085d2dfee2f130d2eb"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
